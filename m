From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-10-07
Date: Thu, 23 Oct 2025 10:09:30 +0000
Message-ID: <449539.c3436129305@nixpkgs.nixlore.dev>
In-Reply-To: <449539@nixpkgs.nixlore.dev>
References: <449539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449539#issuecomment-3436129305
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `sbcl` was broken on x86_64-darwin previously and now also aarch64-darwin
  https://hydra.nixos.org/build/310152061
  maintainers: @7c6f434c @lukego @nagy @Uthar @hraban
  report says that this affects over a thousand jobs (I missed or forgot this large number somehow)
