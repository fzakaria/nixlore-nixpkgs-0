From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/manual-file-edits: init
Date: Mon, 13 Apr 2026 21:09:00 +0000
Message-ID: <509418.c4239646656@nixpkgs.nixlore.dev>
In-Reply-To: <509418@nixpkgs.nixlore.dev>
References: <509418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509418#issuecomment-4239646656
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's sort of a terrible developer experience, though, especially since there is no feedback offered (it just silently adds/removes the user). And I think that the status quo, where committers manually go through the commit history and verify that the user was not added manually (if they do so!) is undesirable as well (in part because when something is found, we need to wait for the issue to be resolved, which also holds up any correctly-done team changes).
