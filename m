From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_35: 2.35.1 -> 2.35.2
Date: Thu, 13 Aug 2026 13:06:05 +0000
Message-ID: <552079.c5280815550@nixpkgs.nixlore.dev>
In-Reply-To: <552079@nixpkgs.nixlore.dev>
References: <552079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552079#issuecomment-5280815550
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That unit tests is for catching buggy boost.context that I backported fixes to it https://github.com/NixOS/nixpkgs/pull/546405. That should be in master now though, and it didnt fail for me when building this branch? Are you testing against some other nixpkgs or am I confused and it is not in fact in master?
