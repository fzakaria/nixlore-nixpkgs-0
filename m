From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockoutcitylauncher: init at 2.4.6
Date: Sun, 09 Aug 2026 19:33:02 +0000
Message-ID: <550811.c5233467267@nixpkgs.nixlore.dev>
In-Reply-To: <550811@nixpkgs.nixlore.dev>
References: <550811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550811#issuecomment-5233467267
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver I've fixed the issue with the developer console by adding an prebuild script. The mentioned discord-rpc error should happen if you don't have discord running.

For the version check I don't know a flag to disable it. Claude was telling me that I maybe need a patch for this. I've never done this before and I have not enough knowledge about the code that triggers this check.
