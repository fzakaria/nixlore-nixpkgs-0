From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: enforces security in addition to just building FHS (upcoming fix in bubblewrapper)
Date: Thu, 30 Jul 2026 16:42:19 +0000
Message-ID: <546900.c5133688998@nixpkgs.nixlore.dev>
In-Reply-To: <546900@nixpkgs.nixlore.dev>
References: <546900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546900#issuecomment-5133688998
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Capabilities do not work in user namespaces, bubblewrap flags or not.
