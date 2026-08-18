From: "uwu-420" <uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] opencloud: 7.2.0 -> 7.2.3, opencloud.web: 7.2.0 -> 7.1.4
Date: Tue, 18 Aug 2026 09:19:26 +0000
Message-ID: <553618.c5326173206@nixpkgs.nixlore.dev>
In-Reply-To: <553618@nixpkgs.nixlore.dev>
References: <553618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553618#issuecomment-5326173206
X-GitHub-Login: uwu-420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @SuperSandro2000, [Hydra built OpenCloud 7.2.0 successfully on x86_64-darwin](https://hydra.nixos.org/build/342280761), including the activitylog test that failed here. `services/activitylog/pkg/service` is byte-for-byte identical between v7.2.0 and v7.2.3, and the only `go.mod` change is `github.com/opencloud-eu/reva/v2` 2.46.6 to 2.46.7. Could you rerun the Darwin builds to see whether the failure is flaky?
