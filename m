From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-custodian: fix build
Date: Thu, 26 Mar 2026 22:29:31 +0000
Message-ID: <503603.r4017698270@nixpkgs.nixlore.dev>
In-Reply-To: <503603@nixpkgs.nixlore.dev>
References: <503603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503603#pullrequestreview-4017698270
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Looking at the [tabulate 0.10.0 changelog](https://github.com/astanin/python-tabulate/blob/v0.10.0/CHANGELOG), relaxing the version should be fine
- Verified basic functionality of the CLI (`custodian --help`, `custodian schema`, `custodian version`)
- Verified that `cloud-custodian` builds on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
