From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] licenses: add `Reticulum License`
Date: Thu, 25 Jun 2026 10:25:33 +0000
Message-ID: <535222.rc3473652685@nixpkgs.nixlore.dev>
In-Reply-To: <535222.patch.ba44c4a4befd@nixpkgs.nixlore.dev>
References: <535222@nixpkgs.nixlore.dev> <535222.patch.ba44c4a4befd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535222#discussion_r3473652685
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -1323,6 +1323,11 @@ lib.mapAttrs mkLicense (
>        fullName = "Qwt exception 1.0";
>      };
>  
> +    reticulum = {
> +      fullName = "Reticulum License";
> +      url = "https://reticulum.network/license";

IANAL, this license is `unfree` from my point of view because of the two usage restrictions:

 > - The Software shall not be used in any kind of system which includes amongst
  its functions the ability to purposefully do harm to human beings.

>- The Software shall not be used, directly or indirectly, in the creation of
  an artificial intelligence, machine learning or language model training
  dataset, including but not limited to any use that contributes to the
  training or development of such a model or algorithm.

The two paragraphs don't go along with "6. No Discrimination Against Fields of Endeavor" of [the Open Source Definition](https://opensource.org/osd).
