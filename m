From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 21 Apr 2026 19:42:32 +0000
Message-ID: <512100.rc3119919422@nixpkgs.nixlore.dev>
In-Reply-To: <512100.rc3119756900@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.rc3119756900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3119919422
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-common-inputs.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-common-inputs.nix

AFAIU propagate-common-inputs is using the libiconv built with nix, its the inputs in `propagate-inputs` that don't work with iOS cross compilation yet (although i'm making good progress getting those working as well). 

But, i've tried w/ and w/o libiconv in propagate, and they both work, so i don't see an issue with 511070 either way


I also may misunderstand your question here tho, (or misunderstand the libiconv situation in nixpkgs) so happy to test against `realLibiconv` pr to verify
