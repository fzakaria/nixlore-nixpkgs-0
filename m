From: "anton-rudeshko" <anton-rudeshko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.55.1 -> 0.56.0
Date: Thu, 04 Dec 2025 20:55:47 +0000
Message-ID: <457518.c3614287611@nixpkgs.nixlore.dev>
In-Reply-To: <457518@nixpkgs.nixlore.dev>
References: <457518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457518#issuecomment-3614287611
X-GitHub-Login: anton-rudeshko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: apparently this breaks Home Manager's `programs.lazygit.settings.git.paging` while `lazygit` trying to auto migrate it to `pagers`

See https://github.com/jesseduffield/lazygit/pull/4953

```
The user config file /home/redacted/.config/lazygit/config.yml must be migrated. Attempting to do this automatically.
The following changes were made:

- Moved git.paging object to git.pagers array

2025/12/04 21:53:03 While attempting to write back migrated user config to /home/redacted/.config/lazygit/config.yml, an error occurred: open /home/redacted/.config/lazygit/config.yml: read-only file system
```
