From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.devpi-*: updates & broken test
Date: Mon, 09 Nov 2026 17:11:54 +0000
Message-ID: <584100.rc4515623712@nixpkgs.nixlore.dev>
In-Reply-To: <584100.rc4509951879@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.rc4509951879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4515623712
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
> @@ -117,6 +117,7 @@ buildPythonPackage (finalAttrs: {
>  
>    disabledTests = [
>      "test_fetch_later_deleted" # incompatible with newer pytest
> +    "test_doczip_uploaded_hook" # flaky test fails intermittently

Thanks for your attention, however I'm not the one experiencing problems with that test. That line is due to your comment: https://github.com/NixOS/nixpkgs/pull/582981#issuecomment-6703499877. Any suggestion what the comment should be?
