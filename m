From: "223740" <223740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: gcc
Date: Wed, 20 Aug 2025 06:31:59 +0000
Message-ID: <435070.c3204376528@nixpkgs.nixlore.dev>
In-Reply-To: <435070@nixpkgs.nixlore.dev>
References: <435070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435070#issuecomment-3204376528
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about enabling it in the _default_ gcc build that we use everywhere. But adding it separately, sure, why not. (like we have `gfortran` attribute and several others)

Shipping two separate packages could lead to significant discrepancies between the two platforms. This approach may impose an unnecessary burden on package maintainers who distribute packages across both platforms and could be counterintuitive. If ObjC support is included in the default package on Darwin, why should it be separated on Linux?
