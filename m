From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue with users.mutableUsers = false
Date: Tue, 02 Dec 2025 00:01:49 +0000
Message-ID: <466978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466978
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday, I tried installing NixOS for the first time with modules I had already written, but nixos-install returned a no group nixbld error and the system would not boot (this was on 25.05).

Today I went to investigate, took a new iso 25.11, got the same error, removed my module with user settings (normal user + root.initialPassword), and everything installed as it should. As far as I understand, this is because nixos-install does chroot and enters mutable commands.

Now that I've dealt with it, it's not a problem, but I would like to know about this before... It could be written in the manual if it is impossible to solve this problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466978
