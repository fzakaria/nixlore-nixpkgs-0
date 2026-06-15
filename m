From: "sonowz" <sonowz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: Add missing dependency 'grpcio' to `google_cloud` integration
Date: Mon, 15 Jun 2026 00:41:02 +0000
Message-ID: <516793.c4703625050@nixpkgs.nixlore.dev>
In-Reply-To: <516793@nixpkgs.nixlore.dev>
References: <516793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516793#issuecomment-4703625050
X-GitHub-Login: sonowz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the [upstream code](https://github.com/home-assistant/core/tree/dev/homeassistant/components/google_cloud) and I think the integration should work without grpcio. Weird 🤔 
I'll further investigate this after I upgrade my NixOS to 26.05. Thanks for the comment
