From: "ItsShamed" <ItsShamed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sshfs: `openssh` input should be overridable
Date: Fri, 12 Sep 2025 10:30:16 +0000
Message-ID: <442332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442332
X-GitHub-Login: ItsShamed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently have a use case where I need to mount a remote file system using SSHFS, but the remote server only accepts authentication via GSSAPI.

The current state of the `sshfs` derivations is that it's built against regular `openssh` without GSSAPI support, so I can't mount the file system since I'm denied access to it.
The problem is that the current structure for the `sshfs` derivations doesn't allow overriding the `openssh` input whatsoever, so I'm stuck with an `sshfs` without GSSAPI support.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442332
