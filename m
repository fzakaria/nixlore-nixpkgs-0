From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheKafka: 4_1: init at 4.1.0
Date: Mon, 08 Sep 2025 05:46:43 +0000
Message-ID: <440619.r3195037726@nixpkgs.nixlore.dev>
In-Reply-To: <440619@nixpkgs.nixlore.dev>
References: <440619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440619#pullrequestreview-3195037726
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

Things I noted:

- Java 17 is still compatible (23 is the max since 4.0)
- Scala version is unchanged as well
- Tests pass

Upstream update notes appear to be missing, but that has happened before.

Reviewed-by: srhb <srhb@users.noreply.github.com>
