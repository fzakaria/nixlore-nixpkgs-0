From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-bootstrap: init 0.6.2, lldap: add ensure options
Date: Mon, 01 Sep 2025 12:50:34 +0000
Message-ID: <425923.c3242252041@nixpkgs.nixlore.dev>
In-Reply-To: <425923@nixpkgs.nixlore.dev>
References: <425923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425923#issuecomment-3242252041
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas Got it, that makes sense. We essentially should have 2 namespaces for declarative vs imperative users and groups. And in the UI, those users and groups should be not editable. Would this work or are there more constraints needed?
