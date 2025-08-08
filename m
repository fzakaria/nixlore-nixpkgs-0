From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: 0.9.5 -> 0.9.6
Date: Fri, 08 Aug 2025 16:48:12 +0000
Message-ID: <431311.r3101567214@nixpkgs.nixlore.dev>
In-Reply-To: <431311@nixpkgs.nixlore.dev>
References: <431311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431311#pullrequestreview-3101567214
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for this PR. However, in order to fully update the package, you still need to update the hashes as mentioned before. In additions, while rebasing your changes, could you please reformat your commit to match the [established convention](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions) (it's the same as the new PR title 😉) and add the [github release link](https://github.com/AppFlowy-IO/AppFlowy/releases/tag/0.9.6) in the commit body.

---

### The hashes you need to update

```diff
      x86_64-linux = {
        urlSuffix = "linux-x86_64.tar.gz";
-       hash = "sha256-GhQaT6vby0VD8dPr88JcDLcBX+r0apdOyip3tk30was=";
+       hash = "sha256-ooeLGNxjtk19N4ftcNk2PufkoAk9cHjU0N6TKYaQNUM=";
      };
      x86_64-darwin = {
        urlSuffix = "macos-universal.zip";
-       hash = "sha256-/hj+8okWufI2ow54xCD+XMZiEsPh0jjG8VN/phx+zgs=";
+       hash = "sha256-bJJ28Q5bEm5Sp1qzdu0MTl4F7kQoE70KOtHfeXeFJ6c=";
      };
```
