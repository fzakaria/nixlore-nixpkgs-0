From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.gtfs-realtime: init at 0.3.2
Date: Tue, 10 Mar 2026 12:35:12 +0000
Message-ID: <498348.c4031061777@nixpkgs.nixlore.dev>
In-Reply-To: <498348@nixpkgs.nixlore.dev>
References: <498348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498348#issuecomment-4031061777
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested gtfs-station-stop on arm mac, need __darwinAllowLocalNetworking flag for the tests to run. the ha plugin does not build on darwin due one of the deps only supports linux
