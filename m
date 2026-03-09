From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [bug][security] Repo for kubernetes-el has been compromised - this affects our package generation somehow?
Date: Mon, 09 Mar 2026 17:19:26 +0000
Message-ID: <498290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498290
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/kubernetes-el/kubernetes-el/issues/383:

> This repository has been compromised a few days ago. I've just discovered this a few minutes ago. Apparently a Github action was used. I've removed the package from Melpa and blocked updating on the Emacsmirror.

Should we update our Elisp package sets and block until resolution?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498290
