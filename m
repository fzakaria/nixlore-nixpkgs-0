From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshp: init at 1.1.4
Date: Sat, 23 May 2026 10:27:06 +0000
Message-ID: <516412.c4525055441@nixpkgs.nixlore.dev>
In-Reply-To: <516412@nixpkgs.nixlore.dev>
References: <516412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516412#issuecomment-4525055441
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Your proposed changes don't build: `install: cannot stat 'sshp.1': No such file or directory`

edit: got it: `installManPage man/sshp.1`
