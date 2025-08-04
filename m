From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Mon, 04 Aug 2025 23:22:59 +0000
Message-ID: <426616.c3152775383@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#issuecomment-3152775383
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe worth mentioned a old attempt, that was cancelled:
- #312552

From [fabaff](https://github.com/fabaff):
> I don't agree with removing `pythonOlder` only because it mention "3.5". It should stay as it in many cases it was added manually and helps to track in some ways the state of the module in Nixpkgs. Same as going for modules which still use `sha256`, mention `format = "setuptools";` or have `six` in their inputs.
> 
> While checking a couple of modules it showed that the entry is simply outdated. During mass updates `pythonOlder` is not checked. Also, upstream is not always aware what releases their module actually support and it doesn't have to align us. If upstream says [`python_requires=">=3.5"`](https://gitlab.com/sousaw/BoltzTraP2/-/blob/v24.1.1/setup.py?ref_type=tags#L280) then our `pythonOlder` entry does reflect hat.
