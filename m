From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleepwatcher: init at 2.2.1
Date: Sat, 01 Nov 2025 20:09:57 +0000
Message-ID: <455927.rc2483896577@nixpkgs.nixlore.dev>
In-Reply-To: <455927.r3407700316@nixpkgs.nixlore.dev>
References: <455927@nixpkgs.nixlore.dev> <455927.r3407700316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455927#discussion_r2483896577
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sleepwatcher/default.nix b/pkgs/os-specific/darwin/sleepwatcher/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      command when the Mac or the display of the Mac goes to sleep mode or wakes
> +      up, after a given time without user interaction or when the user resumes
> +      activity after a break or when the power supply of a Mac notebook is attached
> +      or detached. It also can send the Mac to sleep mode or retrieve the time since
> +      last user activity.
> +    '';
> +    homepage = "https://www.bernhard-baehr.de/";
> +    license = lib.licenses.gpl2Plus;

I'm not 100% convinced this is accurate. The only license statement I see is the text

> All software on this page is published under the [GNU General Public License](http://www.gnu.org/copyleft/gpl.html).

at the bottom of the homepage, but that links to GPL3. Do you have some other source claiming that GPL2 is supported?
