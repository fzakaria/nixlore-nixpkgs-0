From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp3: 1.17.0 -> 1.18.0
Date: Thu, 08 Oct 2026 12:59:43 +0000
Message-ID: <568312.r5456944471@nixpkgs.nixlore.dev>
In-Reply-To: <568312@nixpkgs.nixlore.dev>
References: <568312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568312#pullrequestreview-5456944471
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems fine. read through the diff, i see nothing super liable to cause breakage; there are additions of a few functions to the api, but fwict nothing here should cause problems. built `nghttp3` and `nghttp3.tests` on all three major platforms.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
