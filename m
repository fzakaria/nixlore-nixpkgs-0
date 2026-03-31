From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-documentserver: 9.2.1 to 9.3.1
Date: Tue, 31 Mar 2026 06:40:05 +0000
Message-ID: <501328.c4160297126@nixpkgs.nixlore.dev>
In-Reply-To: <501328@nixpkgs.nixlore.dev>
References: <501328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501328#issuecomment-4160297126
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I now diagnosed the error is an upstream issue with the Dutch locale. I've reported it upstream ([ONLYOFFICE/DocumentServer#3635](https://github.com/ONLYOFFICE/DocumentServer/issues/3635)) and will keep this draft until it is resolved.

As pointed out in that thread we're likely missing a `merge_and_check.py` invocation in our build, to be continued
