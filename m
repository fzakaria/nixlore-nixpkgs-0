From: "Jaakkonen" <Jaakkonen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 06:52:47 +0000
Message-ID: <447265.c3350239025@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3350239025
X-GitHub-Login: Jaakkonen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running this and it shows warnings that the installation method is native but the `.local/bin/claude` binary doues not exist. Just FYI that all users are gonna get this and possibly question it.

```

 ▐▛███▜▌   Claude Code v2.0.0
▝▜█████▛▘  Sonnet 4.5 · Claude Max
  ▘▘ ▝▝    /home/user/dir

 ● installMethod is native, but directory /home/user/.local/bin does not exist

 ● installMethod is native, but claude command not found at /home/user/.local/bin/claude

────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
> Try "edit main.py to..."
────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
  ? for shortcuts
```
