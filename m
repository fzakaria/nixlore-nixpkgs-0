From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: change `format = "pyproject"/"other";` to `pyproject = true/false;`
Date: Sat, 02 May 2026 22:58:43 +0000
Message-ID: <515980.r4215622108@nixpkgs.nixlore.dev>
In-Reply-To: <515980@nixpkgs.nixlore.dev>
References: <515980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515980#pullrequestreview-4215622108
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm fine with this as-is, but i would like to use the pyproject migration to also modernize a bit the derivations :eyes:
`devede`, `neuron`. `flask-sqlalchemy` could be change to use `build-system`/`dependencies`

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
