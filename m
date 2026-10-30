From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Fri, 30 Oct 2026 03:54:58 +0000
Message-ID: <552103.c6514562717@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-6514562717
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this work with release [v1.0.0](https://github.com/stalwartlabs/stalwart/releases/tag/v1.0.0) ?

having looked through the changes, it should work! there are a few schema changes, but the schema validation is based off of the gzipped schema.json in the stalwart package's source.

going to be migrating tonight! is should be light-years better than migrating from the trainwreck that was 0.15 to 0.16
