From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.3.3 -> 8.4.2
Date: Sun, 27 Sep 2026 10:25:09 +0000
Message-ID: <544890.c5855018918@nixpkgs.nixlore.dev>
In-Reply-To: <544890@nixpkgs.nixlore.dev>
References: <544890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544890#issuecomment-5855018918
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version [`8.5.0`](https://github.com/pallets/click/releases/tag/8.5.0) is out. This release fixes an issue with `ParamType` type hints (https://github.com/pallets/click/commit/3b16957cba718a6d77ef680114de8e0830c436ba) with the addition of   [`__class_getitem__`](https://docs.python.org/3/reference/datamodel.html#the-purpose-of-class-getitem) (encountered while working on https://github.com/NixOS/nixpkgs/pull/567423).
