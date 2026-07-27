From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pythonMetadataCheckHook: add pythonMetadataCheckName escape-hatch
Date: Mon, 27 Jul 2026 14:50:03 +0000
Message-ID: <546295.c5092847882@nixpkgs.nixlore.dev>
In-Reply-To: <546295@nixpkgs.nixlore.dev>
References: <546295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546295#issuecomment-5092847882
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right but is there a good reason to do so for python3Packages, where you always need to choose your variant inside overrideScope?

I dislike attributes like pytorchWithCuda. But often i check when i apply a change in `config` or with an override whether it actually worked, by for example inspecting the updated pname. IMO a mismatch between the pname and attrname is not a big deal

> But I definitely want to keep the commit making variables local.

alternative here

* https://github.com/NixOS/nixpkgs/pull/546328
