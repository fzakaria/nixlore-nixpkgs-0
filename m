From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: add support for hashed passwords
Date: Sun, 14 Jun 2026 19:53:41 +0000
Message-ID: <531729.rc3410138778@nixpkgs.nixlore.dev>
In-Reply-To: <531729.patch.fe8528d53376@nixpkgs.nixlore.dev>
References: <531729@nixpkgs.nixlore.dev> <531729.patch.fe8528d53376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531729#discussion_r3410138778
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -69,6 +69,17 @@ in
>        description = "Whether to open the firewall for the specified port.";
>      };
>  
> +    hashedPasswords = mkOption {

NixOS module review guidance says introduced options should have type, description, default, and example. hashedPasswords is missing an `example; example = true;` seems sufficient.

AI-assisted disclosure: these review notes were prepared with Codex (GPT-5) and posted at the request of the reviewer, in line with the Nixpkgs Automation/AI policy.
