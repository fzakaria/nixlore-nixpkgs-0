From: "hellerbarde" <hellerbarde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: saving password fails
Date: Sat, 23 Aug 2025 18:53:12 +0000
Message-ID: <428545.c3217256520@nixpkgs.nixlore.dev>
In-Reply-To: <428545@nixpkgs.nixlore.dev>
References: <428545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428545#issuecomment-3217256520
X-GitHub-Login: hellerbarde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: PrusaSlicer uses wxSecretStore to interact with password storage. 

[For Reference](https://github.com/prusa3d/PrusaSlicer/blob/0a12dd5fe07a5c9a8407b89a705785470f1e8752/src/slic3r/GUI/UserAccountCommunication.cpp)
