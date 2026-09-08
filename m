From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apache Airflow: Unsafe Deserialization via Legacy Serialization Keys (__type/__var) Bypass in XCom API
Date: Tue, 08 Sep 2026 21:52:51 +0000
Message-ID: <509900.c5592368624@nixpkgs.nixlore.dev>
In-Reply-To: <509900@nixpkgs.nixlore.dev>
References: <509900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509900#issuecomment-5592368624
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `apache-airflow` 3.2.0 and the latest bumps are to 3.3.1 by bcdfa8feb2a6 on master and 3.3.0 by 92387b86a5fb on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
