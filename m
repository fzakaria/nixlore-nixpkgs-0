From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qmk_hid, qmk-udev-rules: update versions, add telometto as maintainer
Date: Wed, 06 May 2026 09:47:30 +0000
Message-ID: <517243.rc3194480671@nixpkgs.nixlore.dev>
In-Reply-To: <517243.patch.9ed9240ebbcb@nixpkgs.nixlore.dev>
References: <517243@nixpkgs.nixlore.dev> <517243.patch.9ed9240ebbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517243#discussion_r3194480671
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -26989,6 +26989,13 @@
> [...]
>      keys = [ { fingerprint = "6F0F D43B 80E5 583E 60FC  51DC 4936 D067 EB12 AB32"; } ];
>    };
> +  telometto = {
> +     name = "telometto";
> +     email = "nixpkgs.vck46@simplelogin.com";
> +     github = "telometto";
> +     githubId = 65364211;
> +     keys = [ { fingerprint = "1BD2 0559 D5B7 910E C8D2  DC56 04A4 F2BD 258B D627"; } ];

Indentation within the new `telometto` maintainer entry is inconsistent with surrounding entries (extra leading space before `name`, `email`, etc.). Please align attribute indentation to match the 4-space style used elsewhere in this file (e.g., `telotortium` below).
