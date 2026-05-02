From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Moving `format` to `pyproject`
Date: Sat, 02 May 2026 21:53:24 +0000
Message-ID: <515974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515974
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #253154 

This issue represent the state of phase 3 from I moved it here, to avoid cluttering the main issue.
The full list can be generated with the [following script](https://gist.github.com/Sigmanificient/adf17ca6477fea2cf5ce9a24473cd18a).

### When doing a pr

Consider:
- checking for new releases
- dropping archive / broken packages
- some modernization (`finalAttrs`, `dependencies`, rev` -> `tag`)
- checking if he homepage is still up
- if test are disabled, whether it still holds
- ensure the package still work if upstream is inactive

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515974
