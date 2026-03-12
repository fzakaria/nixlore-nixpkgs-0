From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] open-webui: fix self-reference of mariadb
Date: Thu, 12 Mar 2026 04:00:58 +0000
Message-ID: <499042.c4043767935@nixpkgs.nixlore.dev>
In-Reply-To: <499042@nixpkgs.nixlore.dev>
References: <499042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499042#issuecomment-4043767935
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the 25.11 branch's `buildPythonApplication` does not support taking a function (`finalAttrs: {}`). Will be creating a separate fix for backporting.
