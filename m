From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk
Date: Fri, 05 Jun 2026 18:15:30 +0000
Message-ID: <527155.c4634270454@nixpkgs.nixlore.dev>
In-Reply-To: <527155@nixpkgs.nixlore.dev>
References: <527155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527155#issuecomment-4634270454
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll test the PR now, for completeness the command you posted results in this error for me (without `--rebuild`, since that only works if I have already built it):

[build-log.txt](https://github.com/user-attachments/files/28649532/build-log.txt)

The diff of our logs is pretty substantial. No idea what's going on here. The crates that it's trying to pull seem to be completely different. Are you using Nix or Lix?

edit: actually maybe it's just the order things are downloaded in
