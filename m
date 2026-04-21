From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: 1.41.8 -> 2.2.3
Date: Tue, 21 Apr 2026 18:52:07 +0000
Message-ID: <512120.c4291026042@nixpkgs.nixlore.dev>
In-Reply-To: <512120@nixpkgs.nixlore.dev>
References: <512120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512120#issuecomment-4291026042
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe its a good idea to keep the old 1.x version around for another release or so?

I don't think that is a good idea. Firstly by-name version pins aren't really possible so we'd have to move the package which is kinda against the spirit of RFC 140. Secondly the versioning is linear. Version 1.x doesn't get any updates so it will just become more out of date as time goes on, with no security updates. Our feature freeze is in 6 days so we have to get this moving quickly or have to wait for the unrestriction.
