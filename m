From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlykey-agent: modernize and clean up dependencies
Date: Mon, 03 Nov 2025 18:24:06 +0000
Message-ID: <427262.rc2487456448@nixpkgs.nixlore.dev>
In-Reply-To: <427262.patch.08ff199eb356@nixpkgs.nixlore.dev>
References: <427262@nixpkgs.nixlore.dev> <427262.patch.08ff199eb356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427262#discussion_r2487456448
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlykey-agent/package.nix b/pkgs/by-name/on/onlykey-agent/package.nix
> @@ -2,79 +2,74 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
>      hash = "sha256-SbGb7CjcD7cFPvASZtip56B4uxRiFKZBvbsf6sb8fds=";
>    };
>  
> -  propagatedBuildInputs = with python3Packages; [
> -    lib-agent
> -    onlykey-cli

IIRC it did not work without this package installed so I added it to ensure it's installed. I will need to test this change.
