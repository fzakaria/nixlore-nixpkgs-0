From: "Lukezi104" <Lukezi104@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-calculator: currency exchange rates do not load
Date: Mon, 31 Aug 2026 08:35:38 +0000
Message-ID: <558094.c5475864681@nixpkgs.nixlore.dev>
In-Reply-To: <558094@nixpkgs.nixlore.dev>
References: <558094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558094#issuecomment-5475864681
X-GitHub-Login: Lukezi104
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this. I may be missing some context, but I noticed that #476875 and #504987 modify `gnome-calendar/package.nix` rather than `gnome-calculator/package.nix`, despite their titles.

Could the similarly named packages have been mixed up? On my system, making `glib-networking` available to GNOME Calculator restores currency downloads.

For context, I use Niri with Noctalia rather than the full GNOME desktop. Perhaps this could explain why I encounter the problem while it does not reproduce in some other environments?

I am not a software developer and rely on AI assistance for technical investigation.
