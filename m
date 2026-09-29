From: "r-xyz" <r-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genymotion: 3.8.0 -> 3.11.0; add update script; add ulysseszhan to maintainers
Date: Tue, 29 Sep 2026 10:25:34 +0000
Message-ID: <566080.r5351087077@nixpkgs.nixlore.dev>
In-Reply-To: <566080@nixpkgs.nixlore.dev>
References: <566080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566080#pullrequestreview-5351087077
X-GitHub-Login: r-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the changes on 26.05.

Only doubt would be about the change from `${pname}` to explicit `genymotion` during [unpackPhase](https://github.com/NixOS/nixpkgs/pull/566080/changes#diff-67bac2bb8f99808b101e74f5f459ca1b0d60c9b4a75b909bd944a3b56f49c890L70-L72).
Not sure what is the standard suggested practice for that, maybe another maintainer might confirm.

Reviewed-by: r-xyz <r-xyz@users.noreply.github.com>
