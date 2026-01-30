From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: don't overwrite env vars to /usr prefix
Date: Fri, 30 Jan 2026 07:14:22 +0000
Message-ID: <485098.c3822230414@nixpkgs.nixlore.dev>
In-Reply-To: <485098@nixpkgs.nixlore.dev>
References: <485098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485098#issuecomment-3822230414
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 17 packages failed to build:

    aws-workspaces
    bitscope.chart
    bitscope.console
    bitscope.display
    bitscope.dso
    bitscope.logic
    bitscope.meter
    bitscope.proto
    bitscope.server
    celestegame
    ciscoPacketTracer9
    heptabase
    houdini
    jai
    mochi
    pixinsight
    unigine-superposition

Not a regression -- these fail to build already on master (either source fails to download or it cannot be downloaded due to licensing).
