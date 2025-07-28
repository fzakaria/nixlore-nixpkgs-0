From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: skip test too dependent on go version
Date: Mon, 28 Jul 2025 11:53:59 +0000
Message-ID: <428831.c3126880118@nixpkgs.nixlore.dev>
In-Reply-To: <428831@nixpkgs.nixlore.dev>
References: <428831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428831#issuecomment-3126880118
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking at the test itself, I don't think running it provides any value to us. It just checks if the runtime exposed metrics are all present, this is lets say an interesting design decision. 

https://github.com/open-policy-agent/opa/blob/9a73de98f70f4ca07c7084df72f6b33a216b747b/internal/prometheus/prometheus_test.go#L19
