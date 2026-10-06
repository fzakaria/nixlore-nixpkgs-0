From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabiew: unvendor openssl
Date: Tue, 06 Oct 2026 03:19:57 +0000
Message-ID: <570281.r5423433544@nixpkgs.nixlore.dev>
In-Reply-To: <570281@nixpkgs.nixlore.dev>
References: <570281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570281#pullrequestreview-5423433544
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems obviously desirable, as this saves on build time and keeps everything using our hopefully up-to-date system openssl. confirmed that this links libcrypto.so after this change where it did not do so before, and the program seems to at least run (though i don't use it myself).

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
