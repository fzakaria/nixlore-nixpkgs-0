From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.http-message-signatures: add typing-extensions
Date: Sun, 26 Jul 2026 11:04:50 +0000
Message-ID: <545891.rc3652337074@nixpkgs.nixlore.dev>
In-Reply-To: <545891.patch.1ad27597c315@nixpkgs.nixlore.dev>
References: <545891@nixpkgs.nixlore.dev> <545891.patch.1ad27597c315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545891#discussion_r3652337074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/http-message-signatures/default.nix b/pkgs/development/python-modules/http-message-signatures/default.nix
> @@ -31,6 +32,7 @@ buildPythonPackage (finalAttrs: {
>    nativeCheckInputs = [
>      pytestCheckHook
>      requests
> +    typing-extensions

It is not in the deps, but probably a runtime dependency https://github.com/pyauth/http-message-signatures/blob/v2.0.1/http_message_signatures/http_sfv/item.py#L8
