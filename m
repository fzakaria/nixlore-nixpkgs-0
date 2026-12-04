From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: 1.7.1 -> 1.7.2
Date: Fri, 04 Dec 2026 21:51:41 +0000
Message-ID: <596207.c7425231102@nixpkgs.nixlore.dev>
In-Reply-To: <596207@nixpkgs.nixlore.dev>
References: <596207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596207#issuecomment-7425231102
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did some digging on the onnxruntime lib and I got it working if we bundle the plugin but that would change the license. We can't build the plugin from source until Google's dawn is in nixpkgs which sounds like a much harder problem. Would you be able to test this on your machine?

I took some time to also look into this more. Using the prebuilt library works well on my machine! I'm not sure if I'm 100% happy with using a prebuilt library, but at least it works and can provide a really nice performance benefit.
