From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Sun, 08 Feb 2026 15:57:36 +0000
Message-ID: <485482.r3769890628@nixpkgs.nixlore.dev>
In-Reply-To: <485482@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#pullrequestreview-3769890628
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You should do the same for all the packages you are trying to add.
I only did this for `inventree-part-import`.
The most important part is making the tests work using `pytestCheckHook`.
Example : https://github.com/NixOS/nixpkgs/pull/488078/changes
