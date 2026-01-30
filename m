From: "maxschipper" <maxschipper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: fix systemd service executable path
Date: Fri, 30 Jan 2026 13:36:34 +0000
Message-ID: <485323.c3823796932@nixpkgs.nixlore.dev>
In-Reply-To: <485323@nixpkgs.nixlore.dev>
References: <485323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485323#issuecomment-3823796932
X-GitHub-Login: maxschipper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference, this was the error:
`Jan 30 13:36:53 yoga systemd[1440]: Started Vicinae Launcher Daemon.
Jan 30 13:36:53 yoga (vicinae)[230009]: vicinae.service: Unable to locate executable 'vicinae': No such file or directory
Jan 30 13:36:53 yoga (vicinae)[230009]: vicinae.service: Failed at step EXEC spawning vicinae: No such file or directory
Jan 30 13:36:53 yoga systemd[1440]: vicinae.service: Main process exited, code=exited, status=203/EXEC
Jan 30 13:36:53 yoga systemd[1440]: vicinae.service: Failed with result 'exit-code'.
`
