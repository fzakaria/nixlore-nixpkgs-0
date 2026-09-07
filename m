From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pulumi-bin: 3.268.0 -> 3.279.0
Date: Mon, 07 Sep 2026 15:06:23 +0000
Message-ID: <560914.patch.e832124dfc58@nixpkgs.nixlore.dev>
In-Reply-To: <560914@nixpkgs.nixlore.dev>
References: <560914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560914/commits/e832124dfc58fa8cfafb93ba5f875c3aab7970e5
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated with the update script, which now takes plugin versions from
the Pulumi registry. Notable plugin changes:

- alicloud: 3.108.0 -> 4.0.1 (major version bump)
- wavefront: 3.1.12 -> 3.1.9. The previous version came from GitHub
  releases, but the registry, which `pulumi plugin install` and the
  Pulumi docs treat as current, still lists 3.1.9. This is a one-time
  correction to that source of truth.

Changelog: https://github.com/pulumi/pulumi/releases/tag/v3.279.0

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/pu/pulumi-bin/data.nix | 422 ++++++++++++++--------------
 1 file changed, 211 insertions(+), 211 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi-bin/data.nix b/pkgs/by-name/pu/pulumi-bin/data.nix
index 210f6819f4a2..d8faf8fc4ae1 100644
--- a/pkgs/by-name/pu/pulumi-bin/data.nix
+++ b/pkgs/by-name/pu/pulumi-bin/data.nix
@@ -1,156 +1,156 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "3.268.0";
+  version = "3.279.0";
   pulumiPkgs = {
     x86_64-linux = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v3.268.0-linux-x64.tar.gz";
-        sha256 = "02yyy7imvgw2z6i09a6gi8cjc3v6mscpp2rsym5pwcpnm7mayg4h";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v3.279.0-linux-x64.tar.gz";
+        sha256 = "1c2lbmrwxcf68lp1xsgacxdl1lnacfavhjbfdgz7p6i4xidfivsa";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aiven-v6.60.0-linux-amd64.tar.gz";
-        sha256 = "0v8xxkswrhywgvhpck633gn025lljngm570difrj83qc3xwwzklf";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aiven-v6.62.2-linux-amd64.tar.gz";
+        sha256 = "16hvmjwavjwyvwa93mjyckk35sm3hp16lnxfbnh83p25g901l7n1";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-akamai-v12.1.0-linux-amd64.tar.gz";
-        sha256 = "1p8p7w02ld9wsynaizy3bbsk1gm73gjnmwiixg4jrh02bk4q14fl";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-akamai-v12.1.2-linux-amd64.tar.gz";
+        sha256 = "0871iv8k4ydhhg39dkm08b38ymwskz5wiqbc993dcw9pbhpfziwn";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-alicloud-v3.108.0-linux-amd64.tar.gz";
-        sha256 = "0nxvphkbd06xb6wc050fdminvbzcx524dmc3047x3pdjjfrcd52v";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-alicloud-v4.0.1-linux-amd64.tar.gz";
+        sha256 = "14grs41xx6wfc5vwm03i2waw7hphfph97c8gjs8kcnxczl4z5fm5";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-artifactory-v8.11.7-linux-amd64.tar.gz";
-        sha256 = "0w1ychb4wi8gry6zqjf4ahh8mhjzxwld1h0lrkwd2vr86rjrmdzl";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-artifactory-v8.11.9-linux-amd64.tar.gz";
+        sha256 = "0kqs78mwsy4gw5mbh3qprl3g46jf234bwxwzw8gwdyngb360rqrb";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v3.55.0-linux-amd64.tar.gz";
-        sha256 = "11lsn4w8r2qgyayqpn455c9wn3axhb73gpc2pyyv0bakgjkrkpd1";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v3.59.0-linux-amd64.tar.gz";
+        sha256 = "0svvm6aab5wdyfcm6jllwq5bnvcjm7901kfv0rjbdwzn42ah70ld";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v7.50.0-linux-amd64.tar.gz";
-        sha256 = "0g9fyx33l4nviwdj9x1nyh51hz9wnwfyzfcqda6lsjdrw7v8qipw";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v7.56.0-linux-amd64.tar.gz";
+        sha256 = "0vdwacrlijzpzy3r1075h6s6k20aixdd6cv0i885vd3jzrh8bxkz";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azuread-v6.11.0-linux-amd64.tar.gz";
-        sha256 = "0kbba277h5jv673a26wprig194cc67hy51x79lkv18qnl9psn8qv";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azuread-v6.11.1-linux-amd64.tar.gz";
+        sha256 = "08h35krxhvclrxrk288732p1f7cczk95j3xb1mjvzbqakl4yxf7j";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azuredevops-v3.16.1-linux-amd64.tar.gz";
-        sha256 = "13bram9xgllwxasmqvkp4qc10vlkjhd8pb0dcpnzg0pmh2imzjwj";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azuredevops-v3.16.3-linux-amd64.tar.gz";
+        sha256 = "0ii3fn7dbj4sd0qxzfvcwz0i2bpzd797myak7lazk6qvpz7qbskg";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v6.40.0-linux-amd64.tar.gz";
-        sha256 = "1dwsmhbfsbi3i52y1n4wlpl28ji5dfjha8674igjd9sccs6w5gj4";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v6.40.2-linux-amd64.tar.gz";
+        sha256 = "06jdx48263i08ih5j62vn9nsp11j0fmlds0bzpij8rn61ghk496a";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v6.22.0-linux-amd64.tar.gz";
-        sha256 = "1irg2zb1hyrkmh3qla9gr1x2808bkxjjkpy7jp9pljrlasagy96n";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v6.25.0-linux-amd64.tar.gz";
+        sha256 = "136rf8fyfkysi5g7qw70kzsnm33j79h4j4hds1lx5wd0zn4afm3l";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-consul-v3.15.1-linux-amd64.tar.gz";
-        sha256 = "1jyq8pwcifq6y86m0wq6dv2l7jbgin6kdp6man29405ss5l2qhx9";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-consul-v3.15.3-linux-amd64.tar.gz";
+        sha256 = "1ijfywc1i22fry6qv2d49q01akgnnpxl3ya13hrrcizk1nhx88aa";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v5.15.0-linux-amd64.tar.gz";
-        sha256 = "1bs3h5iik9liklvm6v6a97qzfsr3sxqixw26zxqjf1r3w5lryaii";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v5.22.0-linux-amd64.tar.gz";
+        sha256 = "1a4wgxd4r7jgirakhiki0mmlzbc4d0x963qnx5hn4gssbqcz9x5f";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v4.82.0-linux-amd64.tar.gz";
-        sha256 = "139xn94dvw8n2r5b5kc5jdgi0b4wy9zv62nz28kbddrdv348yxip";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v4.86.0-linux-amd64.tar.gz";
+        sha256 = "0f48yrr23wf9fi0m2mchzvhn70ymikpzb4l4dzi903md2xllnm8k";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v5.2.0-linux-amd64.tar.gz";
-        sha256 = "1smsrj4fpk80kxw0p7l26vnlli9q6dcqv466jmcjzha4m13k5p6f";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v5.3.0-linux-amd64.tar.gz";
+        sha256 = "03jcmj4pvydang7w5r09xargfg5wv54kxcglawpwzrvvblr8565n";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-fastly-v12.8.0-linux-amd64.tar.gz";
-        sha256 = "01q57p3p7ci70s9cnyp7higmawk87m79wsrks27rj6ka4wy7nx1f";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-fastly-v13.1.0-linux-amd64.tar.gz";
+        sha256 = "0ly8isag5bqrdaxxwwv4h6kam7szdp8c9624hahf4r9h7p7xca8z";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v10.1.0-linux-amd64.tar.gz";
-        sha256 = "191b8szx8kps281lhl488k869628dwzh84sb5ky7g40bsn5rmnnf";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v10.6.0-linux-amd64.tar.gz";
+        sha256 = "13nn5sh6vid3r64hkwgwgxhanmamlsl5zdi07g3w2rgx7szhmp73";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v6.15.0-linux-amd64.tar.gz";
-        sha256 = "0zzfkgis3kda2yvx1asx9nz3dr5f708761pcl1kyapkwmcrrijaj";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v6.15.1-linux-amd64.tar.gz";
+        sha256 = "0f4mi6kfpa1ryqvyspny8bc71jk35jg4vz0z8z87jzdqcv7vjcn9";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v10.3.1-linux-amd64.tar.gz";
-        sha256 = "1xlnq9vnkc985azx9gafkxcdjsbmznijhq6fx3liq53sld3h1aiq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v10.5.0-linux-amd64.tar.gz";
+        sha256 = "0v5s7fp24xgggsxs9h0ymx2m99798c7npmzgzxj5wbxx3j3j4jy7";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-google-native-v0.32.0-linux-amd64.tar.gz";
         sha256 = "1zra1ck64gs4nwqf62ksfmpbx24lxw6vsgi47j4v8q051m89fgq3";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v1.43.0-linux-amd64.tar.gz";
-        sha256 = "14c7ij4223ai6mbd9nx01hkbngg333mz5982ll6bc3hyfrl7jdgq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v1.44.0-linux-amd64.tar.gz";
+        sha256 = "09871w2n3ihaxgx0wv51l01zxbybpfmj2q2gw5s51g39yylhwbcy";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v4.34.2-linux-amd64.tar.gz";
-        sha256 = "1dlbf8z9x826cahm3mlfxqmsgpv3scrjksphqsjlm3bxi4d4g8xj";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v4.35.1-linux-amd64.tar.gz";
+        sha256 = "15zys1gh5zvz3gmnqsx665c9xpggbacizld31m3br0ld9z1jzv4y";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-linode-v6.7.0-linux-amd64.tar.gz";
-        sha256 = "08s837w3gnlcasf8l1f6qcfzg96kjp2za9b2a10bpqiynk6xdg1l";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-linode-v6.10.0-linux-amd64.tar.gz";
+        sha256 = "0lw874ishdxipw5hd2dfc17d9a16v1cczfiv5x4i8i2nbbvlsgc5";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mailgun-v3.9.1-linux-amd64.tar.gz";
-        sha256 = "08yackl52cwj02jj8zyc3dvckwil41adi59fwwbl618qn3c3vkfw";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mailgun-v3.9.3-linux-amd64.tar.gz";
+        sha256 = "1nns0h3s03b3ysidrk9rwq3z74l8qpwcjp7h0a13b43i4w5bkb58";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mysql-v3.3.2-linux-amd64.tar.gz";
-        sha256 = "1l3qbmnngf73cfhbh8k73mp2qdcnk3yf8g7xs52h9mr93i6xhsnr";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mysql-v3.3.4-linux-amd64.tar.gz";
+        sha256 = "18dzi9v30xbmrwz1mvg2mi7d4rqr6yg8nvv13zj00qj0rwbwsmsn";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v5.5.2-linux-amd64.tar.gz";
-        sha256 = "1kzm4wpqa667m4zbhhgpxc26nz4ihc37fcabykb438pdjwhspzmq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v5.6.0-linux-amd64.tar.gz";
+        sha256 = "1is9ps4nxqygiah4bc6hyfixg1ws8p9jy9iwdp96wr987rq35m7d";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-postgresql-v3.18.1-linux-amd64.tar.gz";
-        sha256 = "1vy679vh1xfpz971cz2m0ravqmckv1ndh2xfcs7lyqrxdhh0z2dp";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-postgresql-v3.18.3-linux-amd64.tar.gz";
+        sha256 = "1pfsf01l3xg361kiwqpw524qzh7xk2l7ig48qz2588ylymfjm4zb";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v4.21.2-linux-amd64.tar.gz";
-        sha256 = "0ws6lvds6bn9vppmjn1gg0a5igl6fv5qjb6d9gykifs9x4xa505r";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v4.21.6-linux-amd64.tar.gz";
+        sha256 = "0x41h2pz275qc90ic55gn29psq80bz4kcggc4vh911fd2nk9hc6j";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-snowflake-v2.21.0-linux-amd64.tar.gz";
-        sha256 = "0cwkv2jrb490vpjgdz7rg2d0k7ccj11pv6mhmbk0dzq7arwaffar";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-snowflake-v2.23.0-linux-amd64.tar.gz";
+        sha256 = "0h77vy062ai9asx71xad536iq8dnk1q6ny8n2shf6c6x8x8svbkx";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-spotinst-v3.138.2-linux-amd64.tar.gz";
-        sha256 = "0h40lmmn7qgm968pmr1vifqd4hbzmmbq0snyrm26a3pryr944xmb";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-spotinst-v3.141.0-linux-amd64.tar.gz";
+        sha256 = "0r3jv07kw8ny2hbha335jxwiy16hvscn2x8xxwzzs32za1b5r6yi";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-sumologic-v1.0.11-linux-amd64.tar.gz";
         sha256 = "0pppwgwl726rfy92fnya9afj3cciw13vzs9r60w2477i3250slqj";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tailscale-v0.29.1-linux-amd64.tar.gz";
-        sha256 = "0psp03qbqkz69jdds8ksmbij6a4cvs9s7d373i9x6k5rzn065y74";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tailscale-v0.30.0-linux-amd64.tar.gz";
+        sha256 = "0sbv79g4b8rj73mjfi8hrqra0s0kfrlw73bn08i1gyha9rj2q9bx";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v5.6.1-linux-amd64.tar.gz";
-        sha256 = "0aqv2br3460h1pvrvpk83ns4zbn7rslpwm3mv875g1901akdj2mg";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v5.6.3-linux-amd64.tar.gz";
+        sha256 = "0i5x89fvx82z3cy85pwn3a11jx7bnl7wwzmkmkqj68yidb9zx4h9";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v7.13.0-linux-amd64.tar.gz";
-        sha256 = "0vgz3g23g128zancm67w0ckiq5ck9i41ar28p98zh23pgwj7cf98";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v7.14.1-linux-amd64.tar.gz";
+        sha256 = "0ycm9jy0994wl1pzg733yja558avrg6pwhvlhya7sk19l68qqqrz";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-venafi-v1.13.2-linux-amd64.tar.gz";
-        sha256 = "0g0dgbisayswbfbj77nip1z823q6qkfl9q8k4b9zbi26d3lvs08j";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-venafi-v1.13.5-linux-amd64.tar.gz";
+        sha256 = "16h87i4kirnsq7q4qb4mnqs7gb9i9m2db7c7srw6al272av0jz5a";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v4.18.1-linux-amd64.tar.gz";
-        sha256 = "1n6li7mlp1lczx5qb148f9dj51w2cfagqv432bjdzxqfmm59wi9d";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v4.19.0-linux-amd64.tar.gz";
+        sha256 = "058as98ypikbwdy493gfbm2y3kfskkklryhc97nbrlfmwy1qy2fd";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-wavefront-v3.1.12-linux-amd64.tar.gz";
-        sha256 = "1xarryvldflhyklhcbsmj3awcjy9d4l40l242glkl3m39hj5q6pg";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-wavefront-v3.1.9-linux-amd64.tar.gz";
+        sha256 = "1gza6gr44wwj1d4yqyrg4clsvpgd38y6mdmnj4afy2ad4b6phpq5";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-yandex-v0.13.0-linux-amd64.tar.gz";
@@ -159,152 +159,152 @@
     ];
     aarch64-linux = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v3.268.0-linux-arm64.tar.gz";
-        sha256 = "0npigxy28126q49y5ljxxr1fnshsfw7j8g9p19xk75vr7clbkha7";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v3.279.0-linux-arm64.tar.gz";
+        sha256 = "1ngvk2sjmlm2g9jnakkvs2cq29a04f6qz16df76hncg0b3p2l1xp";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aiven-v6.60.0-linux-arm64.tar.gz";
-        sha256 = "1wz7jsn6f90k2ccybcnl0pvj24kcp0xvivqm4lpwb0arj19q1mai";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aiven-v6.62.2-linux-arm64.tar.gz";
+        sha256 = "104rl241fc0vz0xcf87fnly6h8jrpi9ip3xvcxmyjhz1j1fxd59p";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-akamai-v12.1.0-linux-arm64.tar.gz";
-        sha256 = "14iad6zppa3galrpkryrr74fnxaj8ajg18npamllc1j9ikhnkssq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-akamai-v12.1.2-linux-arm64.tar.gz";
+        sha256 = "02fdlccfxxv3f66grzzwvim1880iwizq9wawn0jx1sil2qd3f14g";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-alicloud-v3.108.0-linux-arm64.tar.gz";
-        sha256 = "0givc0blhqf1s0pj7r2sckb9gxk9zw508qjgb32z8d41r2vzsv6v";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-alicloud-v4.0.1-linux-arm64.tar.gz";
+        sha256 = "07ylbxq9z5c4r1yc08m5kwczyg2zih97lr5rp8z4ak316sz93xjr";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-artifactory-v8.11.7-linux-arm64.tar.gz";
-        sha256 = "054ci90s4x3my06djrri8ym8bg6q530426zghkxna1zn7mj6kn09";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-artifactory-v8.11.9-linux-arm64.tar.gz";
+        sha256 = "0400lb1vgc1ih4y1fcv45nf4568lwg7jmvz40xjkw0qhq1wimdxf";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v3.55.0-linux-arm64.tar.gz";
-        sha256 = "1pd9qsfdw57zdd4q107lw8k4d09ssjmc2ay5kkgmsr3zzjgqlv5n";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v3.59.0-linux-arm64.tar.gz";
+        sha256 = "0w1pf4da7494z524ygqjfivl2jb4l5qp9vjygfvk9k5y6nnn01jy";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v7.50.0-linux-arm64.tar.gz";
-        sha256 = "1qqwb41l6akk4zr45hzimsx6zgi4jcpykqzk2l57pzlag2z0p5as";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v7.56.0-linux-arm64.tar.gz";
+        sha256 = "0licn7imnlbxawk3hg8if1mxh7q832bsr5c7j2l8di4c9mxmf6db";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azuread-v6.11.0-linux-arm64.tar.gz";
-        sha256 = "1absx5pznlz8vcap1pprmyvy00xsadxsf1icpin5zdab9n6adwh2";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azuread-v6.11.1-linux-arm64.tar.gz";
+        sha256 = "0k0sij0hxna3bqiwamcn60v46sm2rw02snwzkz2bz6zl87cz9086";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azuredevops-v3.16.1-linux-arm64.tar.gz";
-        sha256 = "1pfbakxyfrbg3jljk6v7zinmgz1yhp7i64zmq8qi3swq65riji1d";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azuredevops-v3.16.3-linux-arm64.tar.gz";
+        sha256 = "0h2jy8in3018nk1s5wfrl8l7h3gyhkfan1qxaa31xazq3bl8nfla";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v6.40.0-linux-arm64.tar.gz";
-        sha256 = "0xgvr29d6a5r4zib49r8cxyxg3q80kgfmcd5lk3v1avhf8fkm69n";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v6.40.2-linux-arm64.tar.gz";
+        sha256 = "0ar9rgdzb3di7h7vl8bgcmjy3hdbjld3gkmn7d6mbn9f7djkzigk";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v6.22.0-linux-arm64.tar.gz";
-        sha256 = "199yb027nhjxfv2hhsg17nr7pkpzxiwx7pz9yhma183pcsr5g4hz";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v6.25.0-linux-arm64.tar.gz";
+        sha256 = "0ihjd60gja898klxsphy30skj1blk5ndmjzqz5nhdxr81n8pb7cj";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-consul-v3.15.1-linux-arm64.tar.gz";
-        sha256 = "04qf0ypr4x1ndrcna2fm9hxn323z1dczgf2nc0v16fznr94hfsps";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-consul-v3.15.3-linux-arm64.tar.gz";
+        sha256 = "1z32p3iynby2y9aqx6cfx3fnzr2cliipgp7c92bas81l4wswf572";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v5.15.0-linux-arm64.tar.gz";
-        sha256 = "018fxzabpkxxnlf5fwydbcg1064gsx2gqlmq91pxb2r91g54lpnc";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v5.22.0-linux-arm64.tar.gz";
+        sha256 = "1gr6zvrxwhfisjnpl0xvp5zqxx5kq5dxxyspwc8w6wdrgcjllybd";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v4.82.0-linux-arm64.tar.gz";
-        sha256 = "1rh9ycvnqp3f5jd15zcs2zzfhak9sf2j9n2ah0mv9fnggcws257k";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v4.86.0-linux-arm64.tar.gz";
+        sha256 = "0cl32fl5fxi6qx9y7yh64ciz4jfmciz6kwb3n7zhjyxgfjprrbgv";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v5.2.0-linux-arm64.tar.gz";
-        sha256 = "10ki8937wg7qvi1kk33pj73d0033lv0khmsd6rpm0hhf4bjj7f11";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v5.3.0-linux-arm64.tar.gz";
+        sha256 = "04ivmgbmrn2cb38y1x0fybdf53qg8myv7z4w39wz43ghyfa8byx1";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-fastly-v12.8.0-linux-arm64.tar.gz";
-        sha256 = "1wg2lygrarkshxqz8jy30jm6asiqvdprkpf9z028xakzs54gqpfd";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-fastly-v13.1.0-linux-arm64.tar.gz";
+        sha256 = "1zjjc70mgkidgsiwdgihy1dkl0slqz064g6a4dyj7vyzzgz2k580";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v10.1.0-linux-arm64.tar.gz";
-        sha256 = "0vq06p9x0ypah7bwczrf9fzamk4s57wm7f27qmvapj55cn52pl5f";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v10.6.0-linux-arm64.tar.gz";
+        sha256 = "1lkf119822zxm0n55s2scw6ssc7bn9r57jxichvmi7wg0vxzwad6";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v6.15.0-linux-arm64.tar.gz";
-        sha256 = "00lyfnyd1n5ilpva4ya15rpjfnwhqaxp3ck03rksx7jk14yjgi9g";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v6.15.1-linux-arm64.tar.gz";
+        sha256 = "106qbasavyhjk4bq3m18b70ki18zfs5b8g791wg9c59rkp8xqdqh";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v10.3.1-linux-arm64.tar.gz";
-        sha256 = "0njwj1ar7iffgldad499f0qflyhn3k0jqb41y0fr4a1nwz21dmq2";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v10.5.0-linux-arm64.tar.gz";
+        sha256 = "0mxwsq7m3124r98v9sf7w1dz1vwb6zn6cg08gqxx1y9cs8djsx8x";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-google-native-v0.32.0-linux-arm64.tar.gz";
         sha256 = "0d8m2krbzxjhfm82dgf8p4vm3kk9gk98l798q4ayjrddqqb4mxq4";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v1.43.0-linux-arm64.tar.gz";
-        sha256 = "0n2l62lpxpvkfsq5ab4vp7k5jgzm2w83qbdgailyvgjm698swa53";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v1.44.0-linux-arm64.tar.gz";
+        sha256 = "0nypp8qyz3ahx94l7ax8iqdb14m6rnx7zn85k778q8hq1pwx7hcf";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v4.34.2-linux-arm64.tar.gz";
-        sha256 = "09hdnzm0kk0f4b31gncgcsz7r06n6i68v4h3my6dck2ccbww2mhl";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v4.35.1-linux-arm64.tar.gz";
+        sha256 = "1j9sk64ypkwq7jiw6d81bb22hz4a525r27g32kl12wci2sb7d00s";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-linode-v6.7.0-linux-arm64.tar.gz";
-        sha256 = "160ljy0mpycdnwfg94n7hlplgaz7mzl47ycnnwqzy40688l0d3k1";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-linode-v6.10.0-linux-arm64.tar.gz";
+        sha256 = "1glc00xkcbb7zjlrp418f6i0vddpd035y6r0lrmm05p7spq0kd9g";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mailgun-v3.9.1-linux-arm64.tar.gz";
-        sha256 = "18axxlghaz40s86dc8vbs6283q3pkypjnqxxr5zrf5ylkajsdqc0";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mailgun-v3.9.3-linux-arm64.tar.gz";
+        sha256 = "1k75b7zxsrm5328v2n38ghkzvi7kzay3l4kfk6va4bhbfgx0ksj9";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mysql-v3.3.2-linux-arm64.tar.gz";
-        sha256 = "05a7xwmvsvvpbcl238130i5bd729xgwnnsw4xanfdfkdfjimjkw4";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mysql-v3.3.4-linux-arm64.tar.gz";
+        sha256 = "0kanqcxz9b9yx0ki7qk7bhx32w31acy114xs88s9pnjm9x70f1s0";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v5.5.2-linux-arm64.tar.gz";
-        sha256 = "1c2sb61g5h0z6jhn8zrwn0am8iqlxfky9q874v3l38d5wfv5smpl";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v5.6.0-linux-arm64.tar.gz";
+        sha256 = "00pv0mqdz48qia5l1xyc9cg53j3bnm3pazq5ix82p9pfdsyg1iyq";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-postgresql-v3.18.1-linux-arm64.tar.gz";
-        sha256 = "0ybmng7fndyx3j0480rfircs743jy12g53w0sd8jxarmwmynq5hl";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-postgresql-v3.18.3-linux-arm64.tar.gz";
+        sha256 = "10apmifwvw1yjhgg4w0pdjf0i7ggarcs0226j4z19mygi58wphfw";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v4.21.2-linux-arm64.tar.gz";
-        sha256 = "0x7198pq5lzjfv06g28l5wk7kvg2jkgdfldcgcd27vkmdgfm2lqc";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v4.21.6-linux-arm64.tar.gz";
+        sha256 = "1gc475iqnqvqx94prqk3ywyjij9m7q5vjnd51yz65qd9n1f2z3ya";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-snowflake-v2.21.0-linux-arm64.tar.gz";
-        sha256 = "029g1n0amlaywx1n9ys67hzsxwkx281gxh4ng070wqkd1icc3rwv";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-snowflake-v2.23.0-linux-arm64.tar.gz";
+        sha256 = "1nhas5jwxlqr0r62ffknj5a3igd2vy0i93yb29c8a2nd3iqvvhbg";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-spotinst-v3.138.2-linux-arm64.tar.gz";
-        sha256 = "13mmg0ldhqdfmzbmb3cr6p8zf9xf2c2dk985gaammd4nd5gk817f";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-spotinst-v3.141.0-linux-arm64.tar.gz";
+        sha256 = "0yqbg161l0lxb6z6gilrjgyhxixasvvxacgkhn84vzj132aw4w08";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-sumologic-v1.0.11-linux-arm64.tar.gz";
         sha256 = "0glljz03v764n53n5l33ji64vj86ipdv5bkr03ijl8wrc22j5syy";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tailscale-v0.29.1-linux-arm64.tar.gz";
-        sha256 = "1arwg0qjzxbvxn6c0xsfvfi279gp920qc8ys3xa9vm0k2lr07yxb";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tailscale-v0.30.0-linux-arm64.tar.gz";
+        sha256 = "0anms5y3yvz0g3v0qjlf4zm2db0f5im6kyjiq7h229wlgmihiwwk";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v5.6.1-linux-arm64.tar.gz";
-        sha256 = "1jhylzaw8qdl9w53kslldf7nmg6jjc91bdp8yy8i8j50blbk5dsq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v5.6.3-linux-arm64.tar.gz";
+        sha256 = "0kgf9hgi6v6m3n2s6xhdnl42c977vmcjci4d9lx3bvkcc43ajny9";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v7.13.0-linux-arm64.tar.gz";
-        sha256 = "0fk14pp3yjnk8azgxrl40c4fsv875vb5bj6picxw6d4jh4jiqnwj";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v7.14.1-linux-arm64.tar.gz";
+        sha256 = "0c4jk0yg3rdiqw20x75g4125j58zmh16dkk78b5rzap45syz29dp";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-venafi-v1.13.2-linux-arm64.tar.gz";
-        sha256 = "0329g2rpkvnszzknl7bknzx8am45cn6izxq9j21fp2mza38v22nv";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-venafi-v1.13.5-linux-arm64.tar.gz";
+        sha256 = "0akd3p5q6dhm6nj8h7id6a7bw10kjp0p9n3h12znlvlyx473r76k";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v4.18.1-linux-arm64.tar.gz";
-        sha256 = "12j1fczj8cxm1cmr7lzsk1dq9ihbhhsf43m4qjy698gw6gn2ia2z";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v4.19.0-linux-arm64.tar.gz";
+        sha256 = "1ik87xg9g0hzg74rlca88p16mm1n11q0g928rinifq2jiha22507";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-wavefront-v3.1.12-linux-arm64.tar.gz";
-        sha256 = "12ppbwf7csbfmd7m2qvbcg3jfwjlxlylx70lffwk1cwvvkymqb43";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-wavefront-v3.1.9-linux-arm64.tar.gz";
+        sha256 = "1r8vw8gyzzbsci405balmx582nm3cv0hs197g1wb53f989az555g";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-yandex-v0.13.0-linux-arm64.tar.gz";
@@ -313,152 +313,152 @@
     ];
     aarch64-darwin = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v3.268.0-darwin-arm64.tar.gz";
-        sha256 = "1sd4v1k3s43491m6gp0wkbmr9w48crz9bgh4xk84x3xdy229ll7g";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v3.279.0-darwin-arm64.tar.gz";
+        sha256 = "161rvvcx4drcjypw48a1baj3lgl8gxl1bzb1lr3cf5hawlc8hbvx";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aiven-v6.60.0-darwin-arm64.tar.gz";
-        sha256 = "1na165f7wqfafrn5xs388dgi494v2mcfbwdy6c996la6paybbh0m";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aiven-v6.62.2-darwin-arm64.tar.gz";
+        sha256 = "16d6wh9a06znf2s8vgzjr0i89cc1mpd8787nin7mv510idx3gqa3";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-akamai-v12.1.0-darwin-arm64.tar.gz";
-        sha256 = "0pcsg2vmdj56nqpp18qy2vyr6hpnn5mzp14d8xs828vs9kr83cvr";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-akamai-v12.1.2-darwin-arm64.tar.gz";
+        sha256 = "07i1571azbninc70fqsxksfcnwix5p6qf89vjn7b0l5x9ra4shpj";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-alicloud-v3.108.0-darwin-arm64.tar.gz";
-        sha256 = "1jxd1pjfvqwpn1ssvib3vdjn6b8k3q499hxy0r8hpp1am7wcf24g";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-alicloud-v4.0.1-darwin-arm64.tar.gz";
+        sha256 = "0q9cg54ja249696gllk1kybqf2lzbhh48ag2rqs9pqbq1gmv50dp";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-artifactory-v8.11.7-darwin-arm64.tar.gz";
-        sha256 = "11zwa5phqljsx8jhy3m4rj8l0vl04f2x8y3dlvcal7ns2rbcag5m";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-artifactory-v8.11.9-darwin-arm64.tar.gz";
+        sha256 = "0pz0l8gpbv5986nn3l8qqw5f31d9sp01r7jc6yw8cckf9nqh2kax";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v3.55.0-darwin-arm64.tar.gz";
-        sha256 = "0188jd6m0yg1kfxh7gyk0dq1khj5mn8f1l0r443xnhrvzhwqkxpa";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v3.59.0-darwin-arm64.tar.gz";
+        sha256 = "0hyypgw46df93ygfkfvlnqdmzwghvyrhn48bj5ha1wyyan6xjxrc";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v7.50.0-darwin-arm64.tar.gz";
-        sha256 = "1azj7h8nsqc96s46rbz9xqgxda83fn1m727z8f2w9amkmvnaz2vw";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v7.56.0-darwin-arm64.tar.gz";
+        sha256 = "0vz452xfnrwxq46waq0yggqanndww4971xz0zby2776gqk2s8qzx";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azuread-v6.11.0-darwin-arm64.tar.gz";
-        sha256 = "0zh13jqbmk2fdqz0cgg4zd5wwj15md5p92c7l6vyzcg929clyjd4";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azuread-v6.11.1-darwin-arm64.tar.gz";
+        sha256 = "1qa2mx0k6sardgj697f3bcfp9bllaj0cv3fbr3f0h81b0k4d48ca";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azuredevops-v3.16.1-darwin-arm64.tar.gz";
-        sha256 = "0cy6wz3phhjxd1b453bjj0492y3nj12n9mnb2qcx7jf05hhq6i58";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azuredevops-v3.16.3-darwin-arm64.tar.gz";
+        sha256 = "1cp7a3valsa6zs6miw39dkkr71ngzzgmia6y58xzyrzsbwacrcbx";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v6.40.0-darwin-arm64.tar.gz";
-        sha256 = "037rv8n7y7fm3dain8vach003jvvsqgl0rdc8qgfyaj5wr5wpmq2";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v6.40.2-darwin-arm64.tar.gz";
+        sha256 = "16f7rlkhav98zdr8jyrfwv1za8hfkg25q34ww3iqw3va2x4vvcsv";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v6.22.0-darwin-arm64.tar.gz";
-        sha256 = "0g3l6x5jiwv1s4i44q46ksnr7bc438427nwf899rcq9z7hsxbv56";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v6.25.0-darwin-arm64.tar.gz";
+        sha256 = "0rsajzasb4x3jgkxd3kfqxxgj5r62mdfdzm9ibljhs7j6nvpl3x6";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-consul-v3.15.1-darwin-arm64.tar.gz";
-        sha256 = "0phyk41226nvm3dkfi9z3r10b99p8pln4gsli49ls4r6wgg3jaxx";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-consul-v3.15.3-darwin-arm64.tar.gz";
+        sha256 = "0qay078gxcr5lpv65318xik4aia5qgk4x5f9ia37587z5af18h41";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v5.15.0-darwin-arm64.tar.gz";
-        sha256 = "0arb3wpgzwsvzvnayjsaw4sibz2i809bh0f4brfsw0sb8dwnfa2b";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v5.22.0-darwin-arm64.tar.gz";
+        sha256 = "02jlsyr0p97vs71222vfxsh4kypvpc9pxx575csw417wxlmnf226";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v4.82.0-darwin-arm64.tar.gz";
-        sha256 = "0xan1hknmy6vhl7s4k7n2j3pqabl4qkxaah2m0730ih81nw1lm1y";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v4.86.0-darwin-arm64.tar.gz";
+        sha256 = "1z0y4f2zvdzjl45sssppk674jl6baigbjpnjvfgzi13kahqwgdnd";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v5.2.0-darwin-arm64.tar.gz";
-        sha256 = "1k1gmpbw0ljc8a75lvvh5v8k5im1zayj1sizj7vrw8r1idjadahv";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v5.3.0-darwin-arm64.tar.gz";
+        sha256 = "0kcnyriqv5a0xbn2p2sd7r4knfnf868s1ma7l041hbiym4ds5rnc";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-fastly-v12.8.0-darwin-arm64.tar.gz";
-        sha256 = "0gbhvhfbfh5kdpxy2c8xl2silspmigzc2gvjv7azg4hmxc63bz64";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-fastly-v13.1.0-darwin-arm64.tar.gz";
+        sha256 = "0k3h2kzwgj32r7gz83mbnkgh7n8xlbzbykb6p7fl9p7hlskw31lg";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v10.1.0-darwin-arm64.tar.gz";
-        sha256 = "1wf38ysmraawfc9lv5laga5inz6ih863gvrij2n94srvij970jak";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v10.6.0-darwin-arm64.tar.gz";
+        sha256 = "1q1dwfm50p4qpzhsv1kg4lf9vm7w4xihyq0d5l43kccz524piq1b";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v6.15.0-darwin-arm64.tar.gz";
-        sha256 = "0i99akb2h89g81gkn01122pg3ai0lydjnwakv3xp9xd0abnl86gq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v6.15.1-darwin-arm64.tar.gz";
+        sha256 = "13l7362ylg44sdplff6m8ab71a7cn3zdgz90pvz3inikj0k91b3r";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v10.3.1-darwin-arm64.tar.gz";
-        sha256 = "1ijj268pwxnl5wggsvimdh0p2mn30lshd7zcig45hw1sgg1hv30h";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v10.5.0-darwin-arm64.tar.gz";
+        sha256 = "08099ldcsh82pvbmlavsgwikchshh1bdwraf0kx1smabxfm8bm4p";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-google-native-v0.32.0-darwin-arm64.tar.gz";
         sha256 = "0caz4kgnnrmdr7n571xc7yqscac9jnjwwpjzbnvx4ib6a91wvsdn";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v1.43.0-darwin-arm64.tar.gz";
-        sha256 = "1b5py934jd3aav9y3d12v1w27jv5c861db7knnv0i897gwarvgza";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v1.44.0-darwin-arm64.tar.gz";
+        sha256 = "0d8arcg48sssqbcxfy21ds5iciq3cfy0rwcf6p2fph2k91y6n167";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v4.34.2-darwin-arm64.tar.gz";
-        sha256 = "0cxbilsm8hqf4zf79lwncb0dczwi5bsy18gmp7zvpdhqf4i0ghkb";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v4.35.1-darwin-arm64.tar.gz";
+        sha256 = "1714bsz3har99hvx1gkqysls3h05l84k2yy4mkpb6y6nxdvijk5a";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-linode-v6.7.0-darwin-arm64.tar.gz";
-        sha256 = "16fnnmpdq9lg5d9njcps6v4qj617d3bkx1957sxi7r4lq6sldzk4";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-linode-v6.10.0-darwin-arm64.tar.gz";
+        sha256 = "0zgbli1llfimhqa80xkh0j4692ics6rngvqaw1fdgd0g9vfdbrw4";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mailgun-v3.9.1-darwin-arm64.tar.gz";
-        sha256 = "093g51mzcp8l1k1ygyhv62lp0484amrild03xvaq07d06pcz6m7i";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mailgun-v3.9.3-darwin-arm64.tar.gz";
+        sha256 = "1amwh2pvpxx54gk13967a8h7fwr1p6plwxbgdg2fnk46m3iyx9xs";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mysql-v3.3.2-darwin-arm64.tar.gz";
-        sha256 = "1awpk3z8cp9hcg2qnh1kbp346ann86v30cyp67n00x4pxl2bbybc";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mysql-v3.3.4-darwin-arm64.tar.gz";
+        sha256 = "16bhfpvzc9s168rdygjmzdq97426iazprdyplk6ravdri4k827w8";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v5.5.2-darwin-arm64.tar.gz";
-        sha256 = "1qm15wkidyv6zyqwzzp8ypfypilyss2lv2206zm7bxvidkxixwry";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v5.6.0-darwin-arm64.tar.gz";
+        sha256 = "044krwfkwjain6sr7yk95qcygx91wdskrm3zkp3r16yrvxb9szx4";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-postgresql-v3.18.1-darwin-arm64.tar.gz";
-        sha256 = "13g1aimxfvkn6q55i63d784vbyr5jzhzsm58z5wgk7pp3fm2j07a";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-postgresql-v3.18.3-darwin-arm64.tar.gz";
+        sha256 = "1ndm5xd4j8k3gyvpi1fwp6z51sz1xwgld8g3qv5zdh83n9njjb9k";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v4.21.2-darwin-arm64.tar.gz";
-        sha256 = "1ykcaggahinzdmh8whzb70xpyf8l5v6zmiw15526qcjm50c9jqk9";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v4.21.6-darwin-arm64.tar.gz";
+        sha256 = "0mmlhhkn9bkisgpwr0fczdf54q983984vccyvly3xlxyia28l8pj";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-snowflake-v2.21.0-darwin-arm64.tar.gz";
-        sha256 = "0f8rvlsbh46vz17f28khc6i4j28a0na2xcivr514wkcxkwwxz2r4";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-snowflake-v2.23.0-darwin-arm64.tar.gz";
+        sha256 = "1hj17jzga75j95m4cjzissb8nhdkqwp7pq3af3pg531vsyl6si0l";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-spotinst-v3.138.2-darwin-arm64.tar.gz";
-        sha256 = "1x2xm3rlm9cwkq2jfnp8227s56ynzvv7d11rhl34603jlv59qbk9";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-spotinst-v3.141.0-darwin-arm64.tar.gz";
+        sha256 = "0arb6alv6x4cq9w4fw5jdiax4s8wgn9hmxgifqfdp7abm64pi7yr";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-sumologic-v1.0.11-darwin-arm64.tar.gz";
         sha256 = "1c4pn5nr8d97n9bqd7vz9gzlbi50hnfjylwwch445ylqp5l8gvqf";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tailscale-v0.29.1-darwin-arm64.tar.gz";
-        sha256 = "1rp3z2rzp74sbnc3wz4x15pajblrs8qjlgiwhvg4zqhqmygw1c74";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tailscale-v0.30.0-darwin-arm64.tar.gz";
+        sha256 = "12h486b1fg8wyar333jb2frhrxk5kkr5c37nqpgaba57wppahin8";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v5.6.1-darwin-arm64.tar.gz";
-        sha256 = "1zp39sxfn016r3ykxl171z5fbhwqi2ls4qangabiincv8pzkgdzn";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v5.6.3-darwin-arm64.tar.gz";
+        sha256 = "0g54any1k0x12h0a7w9l9w0cdf8v37krhihb3hc9n7clqnfc65rc";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v7.13.0-darwin-arm64.tar.gz";
-        sha256 = "09cbaw1qck5xyjiljd4as4dqiqvgp52d3ki6skwdyvfynka5m0is";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v7.14.1-darwin-arm64.tar.gz";
+        sha256 = "13yvqfms4mfi91ld86kalhafy6djwg5133d8apdv2c0d8qqkgwdn";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-venafi-v1.13.2-darwin-arm64.tar.gz";
-        sha256 = "0q6989gam6a9gy38al22iz51dpmcb04a0gsws070ilszjgiqwc44";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-venafi-v1.13.5-darwin-arm64.tar.gz";
+        sha256 = "1xvkn2jajz025qcpq0rfqjh94gqxgp7r6d9ms3ap3r4w4c8dbarf";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v4.18.1-darwin-arm64.tar.gz";
-        sha256 = "0fhgj9r9n0mrmzg1qp22q7gn30lfphza42684vcfj0c3iwfzi2yq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v4.19.0-darwin-arm64.tar.gz";
+        sha256 = "08bqkddnd5jfvf2jfn73y35ylvv5dy970kxci5wnafzb2w4pnrjd";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-wavefront-v3.1.12-darwin-arm64.tar.gz";
-        sha256 = "0kawk8gbc65ks11xil4jc4gbvnnbakrid6ca1knnmx91cp4i3zj3";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-wavefront-v3.1.9-darwin-arm64.tar.gz";
+        sha256 = "1ws5c2aki0r01y1m1bw9pnpvipbybhdffgmi82gp8mrbln1njbmw";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-yandex-v0.13.0-darwin-arm64.tar.gz";
