From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi-bin: 3.268.0 -> 3.273.0
Date: Thu, 22 Oct 2026 15:10:57 +0000
Message-ID: <577416.patch.88b2443e6c22@nixpkgs.nixlore.dev>
In-Reply-To: <577416@nixpkgs.nixlore.dev>
References: <577416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577416/commits/88b2443e6c22d60fb5e0dd7a912cd54d4734b4b3
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi-bin/data.nix | 374 ++++++++++++++--------------
 1 file changed, 187 insertions(+), 187 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi-bin/data.nix b/pkgs/by-name/pu/pulumi-bin/data.nix
index 812af13341fc..709cc6e54980 100644
--- a/pkgs/by-name/pu/pulumi-bin/data.nix
+++ b/pkgs/by-name/pu/pulumi-bin/data.nix
@@ -1,64 +1,64 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "3.268.0";
+  version = "3.273.0";
   pulumiPkgs = {
     x86_64-linux = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v3.268.0-linux-x64.tar.gz";
-        sha256 = "02yyy7imvgw2z6i09a6gi8cjc3v6mscpp2rsym5pwcpnm7mayg4h";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v3.273.0-linux-x64.tar.gz";
+        sha256 = "0ch4h0chjsaz0yq1crswmyz96qq603p1q3jlhshz0n7xf5kgh27c";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aiven-v6.60.0-linux-amd64.tar.gz";
-        sha256 = "0v8xxkswrhywgvhpck633gn025lljngm570difrj83qc3xwwzklf";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aiven-v6.62.1-linux-amd64.tar.gz";
+        sha256 = "03iwhs5za38v2xsh1r202by3mazqr013yfc5v6fncn5fbkkp99yk";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v3.55.2-linux-amd64.tar.gz";
+        sha256 = "1r2aa55nzqbabcla96f3ahfkv97d8rzcl6rjs5hfxjiz24rfagwc";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v7.50.0-linux-amd64.tar.gz";
-        sha256 = "0g9fyx33l4nviwdj9x1nyh51hz9wnwfyzfcqda6lsjdrw7v8qipw";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v7.52.1-linux-amd64.tar.gz";
+        sha256 = "10dhrbs4q0nfv3y3yss7cpb5bbawsni4nx36vkixcg8hl8j5hw1f";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v6.23.2-linux-amd64.tar.gz";
+        sha256 = "02nwvw2cq90p7l8ny39qj6hajqj0vjqv9p6f18xnni8ricxaf1ki";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v5.17.1-linux-amd64.tar.gz";
+        sha256 = "1rls0zfq79niycsdvqhdjjirb8xy3hv1ld88j4vhlzmipjmvb8id";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v4.82.0-linux-amd64.tar.gz";
-        sha256 = "139xn94dvw8n2r5b5kc5jdgi0b4wy9zv62nz28kbddrdv348yxip";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v4.84.2-linux-amd64.tar.gz";
+        sha256 = "0gahmg6006pfq84qdz4s7y6hxk826jaizn8941phlq1g17nyqicz";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v5.2.0-linux-amd64.tar.gz";
@@ -69,88 +69,88 @@
         sha256 = "0hnardid0kbzy65dmn7vz8ddy5hq78nf2871zz6srf2hfyiv7qa4";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-fastly-v12.8.0-linux-amd64.tar.gz";
-        sha256 = "01q57p3p7ci70s9cnyp7higmawk87m79wsrks27rj6ka4wy7nx1f";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-fastly-v12.8.2-linux-amd64.tar.gz";
+        sha256 = "1c8b93rc94b4ah158ypayc9167sr8ispnvdf2hdm09wczzjp64nc";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v10.1.0-linux-amd64.tar.gz";
-        sha256 = "191b8szx8kps281lhl488k869628dwzh84sb5ky7g40bsn5rmnnf";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v10.2.0-linux-amd64.tar.gz";
+        sha256 = "1rd98i3mwk586jpfcw5908m9nla5njbmnnbz8rs5fb1mzma41qzy";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v6.15.0-linux-amd64.tar.gz";
         sha256 = "0zzfkgis3kda2yvx1asx9nz3dr5f708761pcl1kyapkwmcrrijaj";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v10.3.1-linux-amd64.tar.gz";
-        sha256 = "1xlnq9vnkc985azx9gafkxcdjsbmznijhq6fx3liq53sld3h1aiq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v10.4.0-linux-amd64.tar.gz";
+        sha256 = "1p1a7r345p8fyphkx9vp7cfjxp2b5pxxmmghyivgcpf1ihxkhmj9";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-google-native-v0.32.0-linux-amd64.tar.gz";
         sha256 = "1zra1ck64gs4nwqf62ksfmpbx24lxw6vsgi47j4v8q051m89fgq3";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v1.43.0-linux-amd64.tar.gz";
-        sha256 = "14c7ij4223ai6mbd9nx01hkbngg333mz5982ll6bc3hyfrl7jdgq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v1.43.3-linux-amd64.tar.gz";
+        sha256 = "0hsh1m1q97d1pp46k7imh8dipi60ihrnib25hmsq88syk7pn7vvv";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v4.34.2-linux-amd64.tar.gz";
         sha256 = "1dlbf8z9x826cahm3mlfxqmsgpv3scrjksphqsjlm3bxi4d4g8xj";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-linode-v6.7.0-linux-amd64.tar.gz";
-        sha256 = "08s837w3gnlcasf8l1f6qcfzg96kjp2za9b2a10bpqiynk6xdg1l";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-linode-v6.8.1-linux-amd64.tar.gz";
+        sha256 = "13qx9q52ih0kgx2sgb5vxy4yv6i6qqdacky8g4mpck3sxalnmayf";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mysql-v3.3.3-linux-amd64.tar.gz";
+        sha256 = "0r4k00858ba9q2s2jk1zp6qfbysmbd6b8zkgyl3q68qxni8vfv9z";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v5.5.2-linux-amd64.tar.gz";
-        sha256 = "1kzm4wpqa667m4zbhhgpxc26nz4ihc37fcabykb438pdjwhspzmq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v5.5.4-linux-amd64.tar.gz";
+        sha256 = "188apbyiblj65p2m7ivqmcnc1a4jkm3ly6wmkayiv8ii3fw1jrns";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-postgresql-v3.18.1-linux-amd64.tar.gz";
-        sha256 = "1vy679vh1xfpz971cz2m0ravqmckv1ndh2xfcs7lyqrxdhh0z2dp";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-postgresql-v3.18.2-linux-amd64.tar.gz";
+        sha256 = "1l9ipv1xk4bv7waf0wcmngsp60s5f5zicahpjl0z14vav9kl7jg9";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v4.21.2-linux-amd64.tar.gz";
-        sha256 = "0ws6lvds6bn9vppmjn1gg0a5igl6fv5qjb6d9gykifs9x4xa505r";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v4.21.4-linux-amd64.tar.gz";
+        sha256 = "1x8zl3gl52qrvbi775bz8difxgy9dpdl234kgii2wkzkdjc1d5vj";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-snowflake-v2.21.0-linux-amd64.tar.gz";
-        sha256 = "0cwkv2jrb490vpjgdz7rg2d0k7ccj11pv6mhmbk0dzq7arwaffar";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-snowflake-v2.22.1-linux-amd64.tar.gz";
+        sha256 = "0qf2qk9w9ank5v5v0gagbvy0qx67yy8z0ja0prkwr6mx1vqi03sb";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-spotinst-v3.138.2-linux-amd64.tar.gz";
-        sha256 = "0h40lmmn7qgm968pmr1vifqd4hbzmmbq0snyrm26a3pryr944xmb";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-spotinst-v3.138.4-linux-amd64.tar.gz";
+        sha256 = "0wkilhcfqkd0daa8545jak0x9vji0rb4jlc7cz2v1v243rwy7j1g";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-sumologic-v1.0.11-linux-amd64.tar.gz";
         sha256 = "0pppwgwl726rfy92fnya9afj3cciw13vzs9r60w2477i3250slqj";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tailscale-v0.29.1-linux-amd64.tar.gz";
-        sha256 = "0psp03qbqkz69jdds8ksmbij6a4cvs9s7d373i9x6k5rzn065y74";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tailscale-v0.29.3-linux-amd64.tar.gz";
+        sha256 = "1wjn1r8kavwn648pww0ckzliln199cfqhvay0i39vyn1p1far9gr";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v5.6.1-linux-amd64.tar.gz";
-        sha256 = "0aqv2br3460h1pvrvpk83ns4zbn7rslpwm3mv875g1901akdj2mg";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v5.6.2-linux-amd64.tar.gz";
+        sha256 = "0f3lwsjiny36brnz3q7d0h7fi67zky6p54bwkmarc25fv2qsy6is";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-venafi-v1.13.4-linux-amd64.tar.gz";
+        sha256 = "0rndb3934qywr59ayc3x1k9hcrlszwahh389wrk1mvrs8llmkzb7";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v4.18.1-linux-amd64.tar.gz";
-        sha256 = "1n6li7mlp1lczx5qb148f9dj51w2cfagqv432bjdzxqfmm59wi9d";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v4.18.3-linux-amd64.tar.gz";
+        sha256 = "1d9260lj2i6rlmx1kc96rspkz99rm6hawb21nlh9fpp7fwxzim1w";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-wavefront-v3.1.12-linux-amd64.tar.gz";
@@ -163,60 +163,60 @@
     ];
     aarch64-linux = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v3.268.0-linux-arm64.tar.gz";
-        sha256 = "0npigxy28126q49y5ljxxr1fnshsfw7j8g9p19xk75vr7clbkha7";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v3.273.0-linux-arm64.tar.gz";
+        sha256 = "1mayk68mm19dy8999i33zrnk6ph3yn8z7djr29aq97bxnc0bdqf2";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aiven-v6.60.0-linux-arm64.tar.gz";
-        sha256 = "1wz7jsn6f90k2ccybcnl0pvj24kcp0xvivqm4lpwb0arj19q1mai";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aiven-v6.62.1-linux-arm64.tar.gz";
+        sha256 = "0k37mhwcsmw05sfhbl4m1fv7chp5qaha3b6naqybbfqgz4vdir1h";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v3.55.2-linux-arm64.tar.gz";
+        sha256 = "0byc1ggnc6691y8lk8bmrj5ilciazs4114cz5xhi0lrc5cf9q5jj";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v7.50.0-linux-arm64.tar.gz";
-        sha256 = "1qqwb41l6akk4zr45hzimsx6zgi4jcpykqzk2l57pzlag2z0p5as";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v7.52.1-linux-arm64.tar.gz";
+        sha256 = "1y6s6rv7xhnpns9ya9kpfp2iw38aypmbiyq4ga1dh26wf5mkcxhr";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v6.23.2-linux-arm64.tar.gz";
+        sha256 = "0zic7sbn0i00p9wysm4rlgflxzql0abwz9r248250ly89slhr905";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v5.17.1-linux-arm64.tar.gz";
+        sha256 = "10qi461fym2ndddrpc5m61p0cjk0v9zbyn34aykm483hp6zx6cd3";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v4.82.0-linux-arm64.tar.gz";
-        sha256 = "1rh9ycvnqp3f5jd15zcs2zzfhak9sf2j9n2ah0mv9fnggcws257k";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v4.84.2-linux-arm64.tar.gz";
+        sha256 = "1b9czp5aky5dri5iypp7w8936aw59w9rygi1afgivl48j8f295pn";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v5.2.0-linux-arm64.tar.gz";
@@ -227,88 +227,88 @@
         sha256 = "111pia2f5xwkwaqs6p90ri29l5b3ivmahsa1bji4fwyyjyp22h4r";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-fastly-v12.8.0-linux-arm64.tar.gz";
-        sha256 = "1wg2lygrarkshxqz8jy30jm6asiqvdprkpf9z028xakzs54gqpfd";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-fastly-v12.8.2-linux-arm64.tar.gz";
+        sha256 = "0hkiab3lrfjglay7jqwnaayg5qvkirf6insdknyk4rs4mw9akzck";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v10.1.0-linux-arm64.tar.gz";
-        sha256 = "0vq06p9x0ypah7bwczrf9fzamk4s57wm7f27qmvapj55cn52pl5f";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v10.2.0-linux-arm64.tar.gz";
+        sha256 = "11dl5ynzzs3lx1r4xzq1wjhxqkdlf3ynaskcjfbgrwwlmzcgx5fy";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v6.15.0-linux-arm64.tar.gz";
         sha256 = "00lyfnyd1n5ilpva4ya15rpjfnwhqaxp3ck03rksx7jk14yjgi9g";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v10.3.1-linux-arm64.tar.gz";
-        sha256 = "0njwj1ar7iffgldad499f0qflyhn3k0jqb41y0fr4a1nwz21dmq2";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v10.4.0-linux-arm64.tar.gz";
+        sha256 = "1x313i56xq80a538h4zq27qjl4k5ia2rkwbmp5rw08wp76csjy2d";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-google-native-v0.32.0-linux-arm64.tar.gz";
         sha256 = "0d8m2krbzxjhfm82dgf8p4vm3kk9gk98l798q4ayjrddqqb4mxq4";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v1.43.0-linux-arm64.tar.gz";
-        sha256 = "0n2l62lpxpvkfsq5ab4vp7k5jgzm2w83qbdgailyvgjm698swa53";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v1.43.3-linux-arm64.tar.gz";
+        sha256 = "0wf46bi5kkafh7a0592zbircn23z0dx4fqmpljcqqpwdi483vn52";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v4.34.2-linux-arm64.tar.gz";
         sha256 = "09hdnzm0kk0f4b31gncgcsz7r06n6i68v4h3my6dck2ccbww2mhl";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-linode-v6.7.0-linux-arm64.tar.gz";
-        sha256 = "160ljy0mpycdnwfg94n7hlplgaz7mzl47ycnnwqzy40688l0d3k1";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-linode-v6.8.1-linux-arm64.tar.gz";
+        sha256 = "11hcbq11pxjfy3zi3gwljq19wdspb1y0lqsm6gfnvljdpgz3f6v2";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mysql-v3.3.3-linux-arm64.tar.gz";
+        sha256 = "1dlw6v9mhbfn03nj18ynvp8w35c286rb2ckjahbjv50ja5d9kqli";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v5.5.2-linux-arm64.tar.gz";
-        sha256 = "1c2sb61g5h0z6jhn8zrwn0am8iqlxfky9q874v3l38d5wfv5smpl";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v5.5.4-linux-arm64.tar.gz";
+        sha256 = "08q8pgz3gk19ggvhgvdr6bwcwv7gcyxzh3f1aihlv54znbyndx56";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-postgresql-v3.18.1-linux-arm64.tar.gz";
-        sha256 = "0ybmng7fndyx3j0480rfircs743jy12g53w0sd8jxarmwmynq5hl";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-postgresql-v3.18.2-linux-arm64.tar.gz";
+        sha256 = "1777gh03jnaazlxvgb70ipfk05wx3jq1qbz8b1fr3r3ipbmi7ayk";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v4.21.2-linux-arm64.tar.gz";
-        sha256 = "0x7198pq5lzjfv06g28l5wk7kvg2jkgdfldcgcd27vkmdgfm2lqc";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v4.21.4-linux-arm64.tar.gz";
+        sha256 = "0yj2dy55b3ynnd86c8zbsl5cmh6f8jn9z5n3ywyy5rffhb2ddm72";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-snowflake-v2.21.0-linux-arm64.tar.gz";
-        sha256 = "029g1n0amlaywx1n9ys67hzsxwkx281gxh4ng070wqkd1icc3rwv";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-snowflake-v2.22.1-linux-arm64.tar.gz";
+        sha256 = "1bps2bmiybx6d6ysjswcny5i6swgv4v31kpbrj570q4yh2ndzqns";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-spotinst-v3.138.2-linux-arm64.tar.gz";
-        sha256 = "13mmg0ldhqdfmzbmb3cr6p8zf9xf2c2dk985gaammd4nd5gk817f";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-spotinst-v3.138.4-linux-arm64.tar.gz";
+        sha256 = "0cgxl67s160yxd4bpirnyr4dvis3j5y4476y0qqsmpyhb8ykx17z";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-sumologic-v1.0.11-linux-arm64.tar.gz";
         sha256 = "0glljz03v764n53n5l33ji64vj86ipdv5bkr03ijl8wrc22j5syy";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tailscale-v0.29.1-linux-arm64.tar.gz";
-        sha256 = "1arwg0qjzxbvxn6c0xsfvfi279gp920qc8ys3xa9vm0k2lr07yxb";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tailscale-v0.29.3-linux-arm64.tar.gz";
+        sha256 = "13mfy7jbjgj8p274vxvaay3qlknzcam7k5y9zbqhm2bbsbgpq488";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v5.6.1-linux-arm64.tar.gz";
-        sha256 = "1jhylzaw8qdl9w53kslldf7nmg6jjc91bdp8yy8i8j50blbk5dsq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v5.6.2-linux-arm64.tar.gz";
+        sha256 = "1jx9mvlh1ldz8p3m0b637dx84ir9gg0lalc9gwp6ypiicx2anv5p";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-venafi-v1.13.4-linux-arm64.tar.gz";
+        sha256 = "1zd1g601dnz69jxq8l0ys4d0hqc84pdlq3vlf2ijsip3vjikwgiy";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v4.18.1-linux-arm64.tar.gz";
-        sha256 = "12j1fczj8cxm1cmr7lzsk1dq9ihbhhsf43m4qjy698gw6gn2ia2z";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v4.18.3-linux-arm64.tar.gz";
+        sha256 = "0xy7z5ids3i78czw887mrncf1riwri9c6l7h8h1n1bm978vj0nrs";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-wavefront-v3.1.12-linux-arm64.tar.gz";
@@ -321,60 +321,60 @@
     ];
     aarch64-darwin = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v3.268.0-darwin-arm64.tar.gz";
-        sha256 = "1sd4v1k3s43491m6gp0wkbmr9w48crz9bgh4xk84x3xdy229ll7g";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v3.273.0-darwin-arm64.tar.gz";
+        sha256 = "1y0pp366xgmyihs6jym3q2qkz8jq8yy8la8w5z104rpwzgh3jwp4";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aiven-v6.60.0-darwin-arm64.tar.gz";
-        sha256 = "1na165f7wqfafrn5xs388dgi494v2mcfbwdy6c996la6paybbh0m";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aiven-v6.62.1-darwin-arm64.tar.gz";
+        sha256 = "01b5kx5cwp159zzp84pv8np3crx238rqmjv759axlvpq809q5862";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v3.55.2-darwin-arm64.tar.gz";
+        sha256 = "03zickyb8xsvkaxgzrlpfcxp64adg7axq91z3kj69fzx074f1mjy";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v7.50.0-darwin-arm64.tar.gz";
-        sha256 = "1azj7h8nsqc96s46rbz9xqgxda83fn1m727z8f2w9amkmvnaz2vw";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v7.52.1-darwin-arm64.tar.gz";
+        sha256 = "0si592s77q2jic68vbxqm915xzjk18wg5sa7zvwgss8safq48pgw";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v6.23.2-darwin-arm64.tar.gz";
+        sha256 = "0mdb268qfj4pzz991idrqvqvb3li59iaxvwj17d3mzl4djlmn7aa";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v5.17.1-darwin-arm64.tar.gz";
+        sha256 = "0v4946s067fgk9bnrcp777v9jl8s7vavrgvrnwwwndjy37mkrkg0";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v4.82.0-darwin-arm64.tar.gz";
-        sha256 = "0xan1hknmy6vhl7s4k7n2j3pqabl4qkxaah2m0730ih81nw1lm1y";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v4.84.2-darwin-arm64.tar.gz";
+        sha256 = "0khb8wfax5syk5f2519fizr7wbzwdz9qn3q87lxpg5ysl4wrjnkr";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v5.2.0-darwin-arm64.tar.gz";
@@ -385,88 +385,88 @@
         sha256 = "12bzicm43l7yvh02v5fx3z8v46l9i7a9f677735xi5rjbmd2an4c";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-fastly-v12.8.0-darwin-arm64.tar.gz";
-        sha256 = "0gbhvhfbfh5kdpxy2c8xl2silspmigzc2gvjv7azg4hmxc63bz64";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-fastly-v12.8.2-darwin-arm64.tar.gz";
+        sha256 = "1283ngnc3941xv4f6h1q4q72jqndsv6vcylb922gzs9mpy21ag6q";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v10.1.0-darwin-arm64.tar.gz";
-        sha256 = "1wf38ysmraawfc9lv5laga5inz6ih863gvrij2n94srvij970jak";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v10.2.0-darwin-arm64.tar.gz";
+        sha256 = "0fkkwhj4cfs2dqsjl8q3q5wwr0fcmrvw7g1rh7wbm8mhkm1k7jv8";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v6.15.0-darwin-arm64.tar.gz";
         sha256 = "0i99akb2h89g81gkn01122pg3ai0lydjnwakv3xp9xd0abnl86gq";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v10.3.1-darwin-arm64.tar.gz";
-        sha256 = "1ijj268pwxnl5wggsvimdh0p2mn30lshd7zcig45hw1sgg1hv30h";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v10.4.0-darwin-arm64.tar.gz";
+        sha256 = "1x1r8cp8xmgia3riw4r070cigv1bf8jp41r56sqz7sp43gwvxjfy";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-google-native-v0.32.0-darwin-arm64.tar.gz";
         sha256 = "0caz4kgnnrmdr7n571xc7yqscac9jnjwwpjzbnvx4ib6a91wvsdn";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v1.43.0-darwin-arm64.tar.gz";
-        sha256 = "1b5py934jd3aav9y3d12v1w27jv5c861db7knnv0i897gwarvgza";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v1.43.3-darwin-arm64.tar.gz";
+        sha256 = "0hqsf44gk2l9y91i8cl8miz4wbda42z3bysvbpzcanjh8hcaf3bv";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v4.34.2-darwin-arm64.tar.gz";
         sha256 = "0cxbilsm8hqf4zf79lwncb0dczwi5bsy18gmp7zvpdhqf4i0ghkb";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-linode-v6.7.0-darwin-arm64.tar.gz";
-        sha256 = "16fnnmpdq9lg5d9njcps6v4qj617d3bkx1957sxi7r4lq6sldzk4";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-linode-v6.8.1-darwin-arm64.tar.gz";
+        sha256 = "1wlkg9ww0b6s5ia4pgd17m3ac583pvhqsjd20sqnhplbg878nfpi";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mysql-v3.3.3-darwin-arm64.tar.gz";
+        sha256 = "1hl65296hb3njhcfyj4fgvhirh7yz4nww30cz4xzsa08xa2hakpb";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v5.5.2-darwin-arm64.tar.gz";
-        sha256 = "1qm15wkidyv6zyqwzzp8ypfypilyss2lv2206zm7bxvidkxixwry";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v5.5.4-darwin-arm64.tar.gz";
+        sha256 = "10a727vh0fgfz7ikjaz4knidsqbw7g5wh88g4rdm3kd4nrig5v8x";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-postgresql-v3.18.1-darwin-arm64.tar.gz";
-        sha256 = "13g1aimxfvkn6q55i63d784vbyr5jzhzsm58z5wgk7pp3fm2j07a";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-postgresql-v3.18.2-darwin-arm64.tar.gz";
+        sha256 = "1mw1q40dwr9z0plz3p7ykgp0kwgbwr3gm3p3daz682xilqdms9p9";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v4.21.2-darwin-arm64.tar.gz";
-        sha256 = "1ykcaggahinzdmh8whzb70xpyf8l5v6zmiw15526qcjm50c9jqk9";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v4.21.4-darwin-arm64.tar.gz";
+        sha256 = "0a7xrnc6fp65vncy24csb8akixkkaxrdz98aghpbb5xybfxkvhac";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-snowflake-v2.21.0-darwin-arm64.tar.gz";
-        sha256 = "0f8rvlsbh46vz17f28khc6i4j28a0na2xcivr514wkcxkwwxz2r4";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-snowflake-v2.22.1-darwin-arm64.tar.gz";
+        sha256 = "09zix93l2v36m5adzca362hhgls1aj489h7rsijisc96gxncp10b";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-spotinst-v3.138.2-darwin-arm64.tar.gz";
-        sha256 = "1x2xm3rlm9cwkq2jfnp8227s56ynzvv7d11rhl34603jlv59qbk9";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-spotinst-v3.138.4-darwin-arm64.tar.gz";
+        sha256 = "0007pi32s4i1zk5s94y1g9dawckjp27zg4dxk7if9hdyvx8dsi63";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-sumologic-v1.0.11-darwin-arm64.tar.gz";
         sha256 = "1c4pn5nr8d97n9bqd7vz9gzlbi50hnfjylwwch445ylqp5l8gvqf";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tailscale-v0.29.1-darwin-arm64.tar.gz";
-        sha256 = "1rp3z2rzp74sbnc3wz4x15pajblrs8qjlgiwhvg4zqhqmygw1c74";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tailscale-v0.29.3-darwin-arm64.tar.gz";
+        sha256 = "17y5x9rwlhlh5vr96wywvffbvndzs5br8qaffq2fy1rhy8phwhf4";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v5.6.1-darwin-arm64.tar.gz";
-        sha256 = "1zp39sxfn016r3ykxl171z5fbhwqi2ls4qangabiincv8pzkgdzn";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v5.6.2-darwin-arm64.tar.gz";
+        sha256 = "1d30vy7l5nk659pslgv4lfsdim5wdif8imqbvia6y5p8alaarcvq";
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
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-venafi-v1.13.4-darwin-arm64.tar.gz";
+        sha256 = "0f5rdcscnvk4zdckcrmyq9drn6bga99jrj6cm7ri6hsxr9rqhlrr";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v4.18.1-darwin-arm64.tar.gz";
-        sha256 = "0fhgj9r9n0mrmzg1qp22q7gn30lfphza42684vcfj0c3iwfzi2yq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v4.18.3-darwin-arm64.tar.gz";
+        sha256 = "1fjpx96n5qqw93m9nl65l6ms17vcj84nmcl8hlhn24k62ml89hhc";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-wavefront-v3.1.12-darwin-arm64.tar.gz";
