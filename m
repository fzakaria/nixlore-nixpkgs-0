From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 07:29:08 +0000
Message-ID: <447265.c3350388036@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3350388036
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the comments and updated to v2.0.1.

> I tried running this and it shows warnings that the installation method is native but the .local/bin/claude binary doues not exist. Just FYI that all users are gonna get this and possibly question it.

Yeah that also happens to me, but still seems to work without issues. But I also see the point of potential questions by users of the package. I'm not sure about Anthropic's long-term plan, but it seems they are actively migrating users of npm-based installations to the binary one: ["Some users may be automatically migrated to an improved installation method. Run claude doctor after installation to check your installation type."](https://docs.claude.com/en/docs/claude-code/setup#standard-installation)
