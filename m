From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] COSMIC stable 1.0.2
Date: Sat, 31 Jan 2026 16:45:17 +0000
Message-ID: <479925.c3828813522@nixpkgs.nixlore.dev>
In-Reply-To: <479925@nixpkgs.nixlore.dev>
References: <479925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479925#issuecomment-3828813522
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479925-to-release-25.11 origin/release-25.11
cd .worktree/backport-479925-to-release-25.11
git switch --create backport-479925-to-release-25.11
git cherry-pick -x dd3aba90a41d2498eafaae4636ff057f35904f4a 0da963def8a39537394033d719de0f642d8a6875 a0b9d58eb982df979388bc20e52d5b81ff7f3e91 597fcf05311d700cdd51dbe37c70a93d8d48a990 182a18def49c520c883f2fc13f6edc5be0041e9e 638919526c725803c111fcb911406d2dbcc2edd3 543d3567c31242a4e1b3585a108e9a6a18a9fd4a def1ac0d37c48c1ca81a9793f3b0641f94aba3a1 e207a018882989509dc82dadf0c94351780f5b0c 43c70309ea8f9364ca39cdc51a8189739217f33e e3033eafc971ac47178dbe87646a74ff75bb2c17 38799707f51f378c820af3b13c3b0389d5905530 136431af185fe6ba3424abac4592949f3250b7cd 4fdffc302b41d62a09612134673a3be8df8fa43c 0dd5e2d6490a82c07aa2ac52741a5b661ac7d230 e49d68c49a8e751d0966a978452000d056ba7149 668f8938fccf635514786fc73d33ff770ff06e6f 74305eb87db2039f7fb0e2136460475a3de5c320 e219345809fa3d3d86d9b1f112aa47ee24db5a1d fffe796424eb21b53f840dc422066d57f0bb6f7e e0df004bd8bc8dbdd775b0ec64ff78fb6b7e7223 95ac6b27ff35fbf19ea4b13c8f9d453d1c47e025 c044634bdc230b65e26588ae5d03923ab28c1e09 d5bf0304ce116533a90c49221d1e138e284c176e 58c8c667c8db1866fdf4f684edc442194394251f a9af82e31263af46a9e95bc82378d93bc9cd3e3f
```
