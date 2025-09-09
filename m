From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: add converted OpenVINO SSDLite MobileNetV2 model
Date: Tue, 09 Sep 2025 10:40:53 +0000
Message-ID: <441384.c3270079143@nixpkgs.nixlore.dev>
In-Reply-To: <441384@nixpkgs.nixlore.dev>
References: <441384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441384#issuecomment-3270079143
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work. I think we should factor it out into a dedicated package and also not inline the python code for maintainability.

Ideally we could make this opt-in for openvino users that way. The way frigate bundles things upstream is honestly a bit annoying.
