From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] awscli2: loosen jmespath version constraint
Date: Sat, 09 May 2026 12:36:16 +0000
Message-ID: <518318.r4257783673@nixpkgs.nixlore.dev>
In-Reply-To: <518318@nixpkgs.nixlore.dev>
References: <518318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518318#pullrequestreview-4257783673
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- No breaking changes in [jmespath 1.1.0](https://github.com/jmespath/jmespath.py/blob/1.1.0/CHANGELOG.rst) other than dropping support for old Python versions, so relaxing should be fine
- Verified that the package builds on `x86_64-linux`
- Verified that `aws help` passes on `x86_64-linux`

Thanks! Hit the same issue when trying to run nixpkgs-review on https://github.com/NixOS/nixpkgs/pull/518357.

Reviewed-by: thunze <thunze@users.noreply.github.com>
