From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.12.3 -> 0.12.5
Date: Sat, 31 Oct 2026 20:15:18 +0000
Message-ID: <581266.c6548597278@nixpkgs.nixlore.dev>
In-Reply-To: <581266@nixpkgs.nixlore.dev>
References: <581266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581266#issuecomment-6548597278
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this from an intermediate build caught my interest:
```
┃        > Checking runtime dependencies for chromadb-0.6.3-py3-none-any.whl
┃        >   - posthog not installed
```

perhaps vectorcode overrides chromadb with an older version?
