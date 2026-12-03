From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: change default keyType to ec384 (P-384)
Date: Thu, 03 Dec 2026 17:43:00 +0000
Message-ID: <597121.c7386949609@nixpkgs.nixlore.dev>
In-Reply-To: <597121@nixpkgs.nixlore.dev>
References: <597121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597121#issuecomment-7386949609
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change now also changes the account, because `keyType` is also used for determining the algorithm for the account key. We could build a mechanism to update the account (`keyChange` API), but even then I see no mechanism how to reliably find out which is the account that should be migrated when the keyType is not set to the old default value.
