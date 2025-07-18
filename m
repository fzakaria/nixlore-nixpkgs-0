From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Fri, 18 Jul 2025 17:01:47 +0000
Message-ID: <425607.c3090101464@nixpkgs.nixlore.dev>
In-Reply-To: <425607@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#issuecomment-3090101464
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think I managed to find the link they're using for their internal update process, in the package.json file. This might allow me to grab the latest artifacts, including the ARM one for linux. Stay tuned.

Edit: Works for linux, but not for darwin. The darwin artifact has a completely different filesystem tree and update system, it seems to involve some awfully weird .js/.mjs files, and I'm not finding anything useful with `find`/`grep` related to updating.
