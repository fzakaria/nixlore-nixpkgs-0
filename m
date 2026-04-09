From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/beszel.agent: Default service unit hardening interferes with Intel iGPU monitoring
Date: Thu, 09 Apr 2026 17:01:53 +0000
Message-ID: <508301.c4216036794@nixpkgs.nixlore.dev>
In-Reply-To: <508301@nixpkgs.nixlore.dev>
References: <508301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508301#issuecomment-4216036794
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am totally not in it and I need to read up a few of the systemd options too!
Can you check if `NoNewPrivileges` can be set to true? It is kinds weird that this feature is needed to run it while the `CAP_PERFMON` is enabled!

I will try to incorporate intel specific changes in the open PR. Beszel updates take some time... Maybe I should apply for a commiters bit, but still not sure abt it 😂
