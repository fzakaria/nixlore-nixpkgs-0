From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: add support for hashed passwords
Date: Sun, 14 Jun 2026 19:53:03 +0000
Message-ID: <531729.rc3410137893@nixpkgs.nixlore.dev>
In-Reply-To: <531729.patch.fe8528d53376@nixpkgs.nixlore.dev>
References: <531729@nixpkgs.nixlore.dev> <531729.patch.fe8528d53376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531729#discussion_r3410137893
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.md b/nixos/modules/services/misc/anki-sync-server.md
> @@ -42,6 +42,32 @@ Here, `passwordFile` is the path to a file containing just the password in
>  plaintext. Make sure to set permissions to make this file unreadable to any
>  user besides root.
>  
> +To avoid using plaintext passwords you can enable hashed passwords:
> +(If your `stateVersion ≥ 26.11` this is enabled by default)
> +```nix
> +{
> +  services.anki-sync-server =

the Nix example is not treefmt-formatted. `fmt.check` wants:
   ```diff
   -  services.anki-sync-server =
   -  {
   +  services.anki-sync-server = {
```

AI-assisted disclosure: these review notes were prepared with Codex (GPT-5) and posted at the request of the reviewer, in line with the Nixpkgs Automation/AI policy.
