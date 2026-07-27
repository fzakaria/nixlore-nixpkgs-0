From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: Unable to access library directories outside CWD
Date: Mon, 27 Jul 2026 16:44:37 +0000
Message-ID: <546083.c5094123102@nixpkgs.nixlore.dev>
In-Reply-To: <546083@nixpkgs.nixlore.dev>
References: <546083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546083#issuecomment-5094123102
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to write a failing test, but in writing it I realized what was wrong with my config before. The working directory was a red herring. The true culprit was `744` perms.
