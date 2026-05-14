From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ed-odyssey-materials-helper: 3.6.6 -> 3.8.2
Date: Thu, 14 May 2026 15:50:25 +0000
Message-ID: <520134.patch.b9f4dc21b900@nixpkgs.nixlore.dev>
In-Reply-To: <520134@nixpkgs.nixlore.dev>
References: <520134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520134/commits/b9f4dc21b900ce28270dd791e42da00db8f5d13c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ed/ed-odyssey-materials-helper/deps.json  | 311 +++++++++++++++++-
 .../ed-odyssey-materials-helper/package.nix   |   4 +-
 2 files changed, 308 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json b/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json
index fc4393bc0200..549b47ff2d5d 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json
@@ -111,6 +111,14 @@
    "jar": "sha256-a9QQVOJuuuiLDaWNxj7BEKcO+tXxLYcESTRwx8VJcZA=",
    "pom": "sha256-uFQ5wq04pYG40n+nWy+zC3HN4dT8A8ZE4yMvhN8kWqE="
   },
+  "io/ebean#ebean-gradle-plugin/17.5.0": {
+   "jar": "sha256-+fAXHhhxJe2Y3IGM1MOc4xqkG7Zw6/F8ljPjgYCI4cs=",
+   "module": "sha256-qaNS3wrCmP8OfG/fmaQufOdsHNWotDmHfQKBFvoYWIw=",
+   "pom": "sha256-4f3DrqyyzwYyQvduHmH1BENpZkscW9fRQcFUyvOm2p0="
+  },
+  "io/ebean#io.ebean.gradle.plugin/17.5.0": {
+   "pom": "sha256-BVVYMb7jKolPaH0mvXZbsTy0DgDLeXBdbn+pU323SKQ="
+  },
   "io/freefair/gradle#lombok-plugin/9.2.0": {
    "jar": "sha256-5xNJEu4+fzTSO1yNAmwfoJ/slcWthrjq8/+YbLZi7o0=",
    "module": "sha256-F1FR52j8fEhIhCwrdQVDa+Cs7fgekT3/2+HaYwkB+Y4=",
@@ -567,6 +575,10 @@
    "jar": "sha256-hNOhUFGEhfgUDqmbiphWVnSWKfZDPJK4DHWzaro7CZs=",
    "pom": "sha256-FFcIOFAANPwbR8ggXOHJ1rJVwczdLRr9zcv3XomySjM="
   },
+  "com/h2database#h2/2.2.220": {
+   "jar": "sha256-l4q4YwGNP5ZeOIgFccNik+qLEKgIYZQVnE1dILUPClc=",
+   "pom": "sha256-tbp8XBcINbyupnWMWfo8EOvNepx5LiWzm4a559X72Mo="
+  },
   "com/ibm/icu#icu4j/68.1": {
    "jar": "sha256-B+T4suXJvOIq/BXtmAY8D8k29eYT2CD+rnypB17FUlk=",
    "pom": "sha256-R/+TDdpm090lSpWVqG7GuYUGTrTGge4gxla02Au7G7Q="
@@ -578,6 +590,25 @@
    "jar": "sha256-JzWBbWj4WtyhQReZUYiWU841Wufnq065KjIuoO9nF2c=",
    "pom": "sha256-zLydWo8aIDows0R6Ax8OQulTuhTJ3TieFl24lK2zEBw="
   },
+  "com/sun/istack#istack-commons-runtime/4.1.2": {
+   "jar": "sha256-f9Z5I2H03QD4xWr0ogzswAZt7qSo897Dg0ivI/wilu4=",
+   "pom": "sha256-EiKikL7dtvbpK8mZvOvDaW/NbXIhWFbSJHJ6e8LcOso="
+  },
+  "com/sun/istack#istack-commons/4.1.2": {
+   "pom": "sha256-2Ig+twNkcB2uDjdEnIj9knUResPYYEDonxvj6dR+nJ0="
+  },
+  "com/sun/xml/bind#jaxb-bom-ext/4.0.3": {
+   "pom": "sha256-SkQftgU/yfRooSve6hy48Efq9kNzA34/BJrUMEJ/0PA="
+  },
+  "com/sun/xml/bind/mvn#jaxb-parent/4.0.3": {
+   "pom": "sha256-6WIwlX8fVlh/nP25dKNr7XcH6JYWtakKknss99NHZ28="
+  },
+  "com/sun/xml/bind/mvn#jaxb-runtime-parent/4.0.3": {
+   "pom": "sha256-PjQHp7FdgRMzJfEsVXN8xGeoyhGh5DsTotS9+HBW2no="
+  },
+  "com/sun/xml/bind/mvn#jaxb-txw-parent/4.0.3": {
+   "pom": "sha256-hU4ErXwT/9tlUbKQ6apsCN10JQdTvMgB4HZVB9EYfXw="
+  },
   "com/zaxxer#SparseBitSet/1.3": {
    "jar": "sha256-92uFrbDAByGuJnt8/eTaf3HTEhzCFgyfwAwMifjFPIo=",
    "pom": "sha256-EY1n40Uymhjf9OvRVX+V8MCrS0y51nh0nWZvkjAAF2g="
@@ -619,10 +650,193 @@
    "jar": "sha256-Yl5U0tQDYG0hdD/PbYsHJD7yhEQ9pNwvpBKUQX34Glw=",
    "pom": "sha256-YT1F0/kGPP++cdD0u1U1yHa+JOOkeWTXEFWqCDRBJI4="
   },
+  "io/avaje#avaje-applog-slf4j/1.0": {
+   "jar": "sha256-w3FkkTGRyR76tww7zogfDSNVh7yYSyyoUWuRqDkWFaE=",
+   "pom": "sha256-NgOSJxSj8F/rx0CdyzqoaZVQ1ouNXjcD4Gl2ESq7OfY="
+  },
+  "io/avaje#avaje-applog/1.0": {
+   "pom": "sha256-VgyFAjHzA+SC2HKuWG2dRoaiwq6DbwU7cCtrzM+FI9c="
+  },
+  "io/avaje#avaje-applog/1.2": {
+   "jar": "sha256-0aoLqXx37kQo4/6yPWIjHP0A4ncbP+S3nnOT+FQnM1M=",
+   "pom": "sha256-oTAXy7GX55ApIn/6CGkru0ciOjZFtXNdKBex1N1vX/0="
+  },
+  "io/avaje#avaje-config/4.2": {
+   "jar": "sha256-WWR6DfRioB7Lqoq1RwFaGvsNyRswfjf4PNvQKKBFoaQ=",
+   "pom": "sha256-mWVh50Bc249INs+s8ZOBgGwhpWNAMMCTOEwZs+8Neq8="
+  },
+  "io/avaje#classpath-scanner-api/7.1": {
+   "jar": "sha256-MBJCKnb+ptcPWSHL1yb+a2ZGNVkLwE4IqOV+qWAyxcs=",
+   "pom": "sha256-0Hc8udPa/QwDM7ppvPCuARgEBQYoFdXPmtzpqTT6JSo="
+  },
+  "io/avaje#classpath-scanner/7.1": {
+   "jar": "sha256-ZRZ7Zx7gU7iP/F7l9kX6G8slZIpN6lvCNha6Wj8ozQE=",
+   "pom": "sha256-po5umJ+RQNoYs0ZS3MqxmHt8+G3es1sku3vch2dJl90="
+  },
+  "io/avaje#java8-parent/1.1": {
+   "pom": "sha256-sWYrWu7YQc8uKNPymSAMZUoPl8kh+3D695vbH0WGuDs="
+  },
+  "io/avaje#junit/1.1": {
+   "jar": "sha256-B8cESewVmioZtg+d1h3GNlW3MTi+ctwK+/u3xPscIhU=",
+   "pom": "sha256-qtuELqpKOvG7WgjyT1iMWFJmwe4k1aZNBvTHGBowTLs="
+  },
   "io/bit3#jsass/5.10.4": {
    "jar": "sha256-RB4LWMMGUaSpc2/SCQ8vtWvg4TpH2Ew0YJ39fEkoFOA=",
    "pom": "sha256-3FFUP9H1LCvFVj+SOnwE1RYuIVb/4OOnPCUA+5k2Btw="
   },
+  "io/ebean#ebean-agent/17.5.0": {
+   "jar": "sha256-nIjPzZAtSie75XMC3sMXL+yK8J+28WwBDJdDY/oX5fM=",
+   "pom": "sha256-E13H9BjSD45K/XHQP+qeWXhIZjcMEYm0k5nooOY3KJo="
+  },
+  "io/ebean#ebean-annotation/8.4": {
+   "jar": "sha256-954Fh7r8/Xlftkp35Ejn1xdSExeWb2ZEdMifbBkg2nk=",
+   "pom": "sha256-U9yxLSYWNGx2wy4UxA4c0+jp74ZiJ9sVT+L9L0KRZFU="
+  },
+  "io/ebean#ebean-api/17.5.0": {
+   "jar": "sha256-p5OBao/GPR6hDkULLUSKm+KMas7VlZjtEs3czoEmn6c=",
+   "pom": "sha256-E74kRkydbg4fnTRJS95zeIgGREjCQVhDfIxRkmcJ0Og="
+  },
+  "io/ebean#ebean-core-json/17.5.0": {
+   "jar": "sha256-nz2VbJDn1SLPBacxVscp2AgpmGgSeJ8lPnCrejjBDnU=",
+   "pom": "sha256-MAAGzi2RTrgfhvynoC93owBNdTIV8kjDyRlEAQRH5CY="
+  },
+  "io/ebean#ebean-core-type/17.5.0": {
+   "jar": "sha256-q3Cp/AGmP7+osaeA/Ilog3O8GP0kn/1RSXTJ324DhI4=",
+   "pom": "sha256-Lh7BwWsJTyYaRmZx0sXVK8RUrIdTsoO0+1OD46sPNNE="
+  },
+  "io/ebean#ebean-core/17.5.0": {
+   "jar": "sha256-6m7XsmbuH3zPGH9D8T4LUgBMDAKZuvVOGH65EQVCCQQ=",
+   "pom": "sha256-k3eoKqFDP0846k3LAQUzM2x+KtGr1b10VJR4nmXalDg="
+  },
+  "io/ebean#ebean-datasource-api/10.5": {
+   "jar": "sha256-sgyxChVHFnOcW0yPT0Jxkn9WWvPa5S2FSvcj/7q58zg=",
+   "pom": "sha256-9x0TpGbZmp6JI3I0TRRoHpZZvNwBThXa+lZTgx9VeL0="
+  },
+  "io/ebean#ebean-datasource-parent/10.5": {
+   "pom": "sha256-qU3nqRRs3NWCwb/6PcbmxxRhf+LLHae3H81bYZKxCxM="
+  },
+  "io/ebean#ebean-datasource/10.5": {
+   "jar": "sha256-9TD68YdyG/xl68X8WHJGvnPARQOh9/nNZN+daas80/c=",
+   "pom": "sha256-a7XdRcYl2wP2Em23kAalJrnm4EV/Xsozt9AUqiTVEAA="
+  },
+  "io/ebean#ebean-ddl-generator/17.5.0": {
+   "jar": "sha256-nrYEVqFDm75NOxCMiZt7ZLRiMprypk2QNqD4r5XCLtk=",
+   "pom": "sha256-CoTuE4cobNjFPzfnFE8J3Fv6Tm/vKTUIxSkYw8y5wEg="
+  },
+  "io/ebean#ebean-ddl-runner/2.3": {
+   "jar": "sha256-WtiyjfOZBSETZ444Gmiv7FZJ9Y45rFeobRcjm3PN/eE=",
+   "pom": "sha256-sjRzQjEjtFxsVig1uQ9P2J9Kvl2umjuFyslPolp3pzA="
+  },
+  "io/ebean#ebean-jackson-jsonnode/14.0.0": {
+   "jar": "sha256-h8WCH+KzELFSe7xSbWWTPJeFAwRdB4w8v50TDGNyku4=",
+   "pom": "sha256-FNklHJmh40Ula6n48sK14LAbw00ql0uM+3slUOmELzY="
+  },
+  "io/ebean#ebean-jackson-mapper/17.5.0": {
+   "jar": "sha256-/rTs6wfzirmjdHx9ped/4ls2czVCQ1zJ2FjimBM8p+s=",
+   "pom": "sha256-JEHePtSIMAMdITSJRPSEyrKJDGM8M+JnZ3kQJKGL3Z8="
+  },
+  "io/ebean#ebean-joda-time/14.0.0": {
+   "jar": "sha256-vj3MjhOOLQyPVG6zGzhF00rku/AXo7qnf+1qKLNvsGY=",
+   "pom": "sha256-pzCQ6GPI60141hrzbekUImMMbW7k4j14ImpWzGMlim8="
+  },
+  "io/ebean#ebean-migration-auto/1.2": {
+   "jar": "sha256-oekQWF0XW/Mx/+En8oOr0RLkgcH5tJL2VZ9mqCOoeFs=",
+   "pom": "sha256-6fylCz4GW/tXhQFUivl2xJcjz0IXUQBwN7CdOQuyIVk="
+  },
+  "io/ebean#ebean-migration/14.3.0": {
+   "jar": "sha256-EomX0gCWn1NdpUjyRz1PMWpqjVbMZfCnNXiEThTLoW0=",
+   "pom": "sha256-tOg8TvM6cz3EUUrwHvuLSbLi0Ygu7MrE8F11YDNz1Zk="
+  },
+  "io/ebean#ebean-parent/14.0.0": {
+   "pom": "sha256-yDY2SWe25YxDzVg2SS76MbXmGo8sPEkXAAxmJxIEO5c="
+  },
+  "io/ebean#ebean-parent/17.5.0": {
+   "pom": "sha256-RA/GdaZL4yNcYe1uhOnR6Si54yVgSfEViBOLrfNP6Mw="
+  },
+  "io/ebean#ebean-platform-all/17.5.0": {
+   "jar": "sha256-vwU9XHl4CPqHypvm+Sn3ty34Iz19P+6bEfPMVI8b/oc=",
+   "pom": "sha256-okOBQrmz2Yi58qFDRFJ8Cz/5eWwlQQboBoPvYYErBCI="
+  },
+  "io/ebean#ebean-platform-clickhouse/17.5.0": {
+   "jar": "sha256-hzQVG1b/gFskyh/FxhGc1xpCFhMXObJfDMLZQHiPtpk=",
+   "pom": "sha256-ARZzjkGwlk3NHcM4OabX3SuzlObWfDTafmhHebRbfB0="
+  },
+  "io/ebean#ebean-platform-db2/17.5.0": {
+   "jar": "sha256-KsXQkGd3ntfE7yfiUPDWOPEyVshn9DMLWLFqXmEVO9A=",
+   "pom": "sha256-ZfJaQzLL5y8IziYG1fHIitY+hO3CKldWxREDtC/ms6U="
+  },
+  "io/ebean#ebean-platform-h2/17.5.0": {
+   "jar": "sha256-IPntDybeDAs9KItxguNHGa3QG2wVl48EOggaEDhktdo=",
+   "pom": "sha256-T/DLJN7F7VbAYeKBXGOF0vFKf5UOf+iKjGmBnD3A/Fc="
+  },
+  "io/ebean#ebean-platform-hana/17.5.0": {
+   "jar": "sha256-GLf9ycaeoaGQ5CvYenmh/6R5qTGtFqEoLDdFLoV7qBc=",
+   "pom": "sha256-MfCCjxo4mXH12Ol3RXjjBxF94E+BypQRiR+DHcYvB6I="
+  },
+  "io/ebean#ebean-platform-hsqldb/17.5.0": {
+   "jar": "sha256-1N2+Gb0mK/i3wMBpXSNl9JcAiQQg3vYVfm6fx8NNPbA=",
+   "pom": "sha256-NuMzKYIIarrQGVpr/g1jF0IBkfSy+wCxP9zILSU3Uxk="
+  },
+  "io/ebean#ebean-platform-mariadb/17.5.0": {
+   "jar": "sha256-9aOcnIJ2zL16tg3bCNiHRe4DyuAk7NLV1L6DT05od84=",
+   "pom": "sha256-w0cPTvfj3SVIz/AQyBRGszdHMkvRSjf3ICuRDggCY1Q="
+  },
+  "io/ebean#ebean-platform-mysql/17.5.0": {
+   "jar": "sha256-edy7H1/YqZFZIbHYOL3xqprY/UTTcSYeP2Orjz+klh0=",
+   "pom": "sha256-zRsMsbqQAHJPhtik6YURUq2aqXnevjvNta0ndebV+XE="
+  },
+  "io/ebean#ebean-platform-nuodb/17.5.0": {
+   "jar": "sha256-cmbQdtwKIoT5b9HMARHInVa0jj+8E+yGjLNhucx2M8U=",
+   "pom": "sha256-UafoP8ZbOHnAE4Z7U+VoucZRz3pyv68Qb2ZVLa4mOVo="
+  },
+  "io/ebean#ebean-platform-oracle/17.5.0": {
+   "jar": "sha256-8QPVyTdgzQQCYs8BFv1XCh9pylLZtBCfUuh/TNz8hh4=",
+   "pom": "sha256-ZmcIq9XJWL2V8bmw8ARkeBRwRCXAGtV1u69Pvjr8kv4="
+  },
+  "io/ebean#ebean-platform-postgres/17.5.0": {
+   "jar": "sha256-s0hJlCL5AZt9NhbpjvLgr6TfsuyFWBHCAvgt0rHd09o=",
+   "pom": "sha256-dR3M33tfN6oOLx/ckvVD7IZFrsWSGGGbWv5PUu/kQ2Q="
+  },
+  "io/ebean#ebean-platform-sqlanywhere/17.5.0": {
+   "jar": "sha256-9suK35OvR5dZ5tzcn9gKCO5zEALynayz3jSFa+pHdCc=",
+   "pom": "sha256-YJDyfFF867Gw2eyfoe6walS2JWW6R4cU09HyI+TyRg0="
+  },
+  "io/ebean#ebean-platform-sqlite/17.5.0": {
+   "jar": "sha256-0qqhmbgR8F8yRvoZ4Wc+ukDA1Gs0lh4+4TAxf64FXM4=",
+   "pom": "sha256-et9wF9jt7XOPzFahNyBHX8rZ97t+ZeBo4qstm082LRg="
+  },
+  "io/ebean#ebean-platform-sqlserver/17.5.0": {
+   "jar": "sha256-V+zBqHTCGrQYhExOFaycU0woxZTWB2cDPPzbTwkaV6E=",
+   "pom": "sha256-0ITK5vGFYyLD85ruMM0VaGfGpOtNB1+zYpRxHmvZ5x0="
+  },
+  "io/ebean#ebean-querybean/17.5.0": {
+   "jar": "sha256-cW3vvavhE5Z680xB6E59hgLWjm//fXVHcRofB/D4T/w=",
+   "pom": "sha256-UNQdD4YmORvEkpuXmfSbBRJp/T+9JNSNupGyetnTeTA="
+  },
+  "io/ebean#ebean-test-containers/8.0": {
+   "jar": "sha256-TEwWPjZc4XBDh8iff8HeukJDfZueOMAc0ZQmugn31qw=",
+   "pom": "sha256-NRMeVv6G4hl2DMjnvptL4g3z4/3bUIJIdsr8J3eGUVA="
+  },
+  "io/ebean#ebean-test/17.5.0": {
+   "jar": "sha256-v5VKzS3nGS7DZy1CPugkjOwXGQ8oRQ2aQ7J4NqWoBb4=",
+   "pom": "sha256-w5joKUpuKerSphd+kZhpJf7j9VPjNS9LC3ZaErNEBbc="
+  },
+  "io/ebean#ebean-types/3.0": {
+   "jar": "sha256-I2uf8uNv6Ub4PzJD41101qbUYGQz/pG84AN8XmEdX1k=",
+   "pom": "sha256-1Uy7owBAjr3W75i0aW/Q9X+ZyrXYfbWxtC1JHs2UVNY="
+  },
+  "io/ebean#ebean/17.5.0": {
+   "jar": "sha256-/YGs1iEV8J0jRcFy89Ocp7eB+u46RX447KqPbCQ70Kk=",
+   "pom": "sha256-MlYx/f3BXbSMzX69EuOQsNO4Kg0CKQz6ac7dbF5ZwbQ="
+  },
+  "io/ebean#jakarta-persistence-api/3.1": {
+   "jar": "sha256-x8RohpkRONrLm05T8MHD8jUZbKYusxUT9/COy23PbXA=",
+   "pom": "sha256-Jq6JtXBrI2Ws6aW6kYBnsqEi+21Tu3gaak3iJSnHaPc="
+  },
+  "io/ebean#querybean-generator/17.5.0": {
+   "jar": "sha256-d1rB0Q8AHO5LyzJ/HxNq4A2nED5+PHQ3tSONpS0uO7g=",
+   "pom": "sha256-L1qxNNHG/wmGMMku9m0uBugGlvhfsyFpD3Sgbc1Hr9c="
+  },
   "io/freefair/gradle#jsass-plugin/6.5.0.2": {
    "jar": "sha256-60P1yUo9pgmJNc7Nd749ge8u/xTVpQS7bhhU9OYoX2o=",
    "module": "sha256-iNmRuo7VjChtey18CPn2Mg/5novWYXPDaDkhAEb8f2I=",
@@ -671,6 +885,14 @@
    "module": "sha256-0GTcXD7I99hlLa1ikXLYpO+VhxVC1DjVcOkV8POL0XU=",
    "pom": "sha256-djG/oRgjSC+lzVCOqavzWMTD86rd1+KV3wp/Q40yjhY="
   },
+  "jakarta/activation#jakarta.activation-api/2.1.0": {
+   "jar": "sha256-VujZlAlf5JwoE4xgKRSC9m8Y0SrCtyDpOGl9zmoxNcc=",
+   "pom": "sha256-hw0qdcyS4K7Dfo0WNxBVLTVDGJ6B6cqQCaMl33YMKwY="
+  },
+  "jakarta/activation#jakarta.activation-api/2.1.2": {
+   "jar": "sha256-9T9XjdDrQXDBlaTiFcWaOKv7QSPcuV3ZAv75KHZJn7s=",
+   "pom": "sha256-LKGwDorZMV3L7oMJ8zpsObw9lwPl5DNB1CD4V/LIDt4="
+  },
   "jakarta/el#jakarta.el-api/6.0.1": {
    "jar": "sha256-foS1vtSd4yt5zF6F2QtvWtsalTrGcoOtu0HB4pf5xgU=",
    "pom": "sha256-/MxPuHb+vCFoY/0h6BC8g9LuGLiradxJfHALhPwiukA="
@@ -689,6 +911,13 @@
    "jar": "sha256-Y84AFWOIw2XzrBvnH8+vEUaC/AxFICC1325+wjbhQqs=",
    "pom": "sha256-qxnpAKv5Awo3+DI+Ws66WNQK+I47UqBYuOA95II1ync="
   },
+  "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.0": {
+   "pom": "sha256-4lW43VYeity88NHHus2uynK5Cr9BPy5//TSBd4rhCZA="
+  },
+  "jakarta/xml/bind#jakarta.xml.bind-api/4.0.0": {
+   "jar": "sha256-V+N5atV1NkAIj1+dPFPBg/LCULfa2QUp6j4ZpVFaoSI=",
+   "pom": "sha256-a9atlG7ZyKRKJrYKX8zM/M9fyMy/v/SQS1kXs8aUACs="
+  },
   "javax/json/bind#javax.json.bind-api/1.0": {
    "jar": "sha256-zTvjkfWZ1L71m/sVUleta5HkUh0ZuOlysN+1LfsMX8E=",
    "pom": "sha256-LjhZwbI5E9p6sDuwsY2ITXMKCmPE/xda6ZGJnz/R7h8="
@@ -701,6 +930,10 @@
    "jar": "sha256-mHO0bfGDPJ7o9bwf9oUzdRFdrdiJe8taDf+1hIg17mw=",
    "pom": "sha256-q7nT5k03c0RnMqMO6gsbWmOIi7FDMdKioY8zhdGkw4k="
   },
+  "joda-time#joda-time/2.11.1": {
+   "jar": "sha256-y+845BONZ5xcg05O6n+A1wVoge+pGWtBtqCBhRqn/ps=",
+   "pom": "sha256-vTRHa1Ir8+spolQ4ZZAhiAkauoPPw8x8iCbEq2YqSFc="
+  },
   "joda-time#joda-time/2.14.0": {
    "jar": "sha256-Hi2m+etl8gol2aMYaDHtKz+xT3pI4e+CBhNe5YyxQ9M=",
    "pom": "sha256-YvxXQ2db0rn6tYOmQIC2UIVMKYIU084qocCzlL0IndE="
@@ -720,12 +953,12 @@
    "jar": "sha256-I6LdH1S5EGdZRPTI1IRdfq8beA3Q6ol2NzP9C0OoJYo=",
    "pom": "sha256-vbc6Si9VvNZAv42a4SlslYY2TK4Vxvw/MDsCdLCiJ3I="
   },
-  "net/bytebuddy#byte-buddy-agent/1.17.7": {
-   "jar": "sha256-qbqIfcolKtYbfVFTKU805vO99LJzawQ3PRNhWmlfwP8=",
-   "pom": "sha256-gU7kLWsBF/S40etrHWLBbbTAtZfYOzrY2qV4HrFF19w="
+  "net/bytebuddy#byte-buddy-agent/1.18.1": {
+   "jar": "sha256-1u2rhq6RERuFPZ3QQ4mtLH2rl0Ksdt1q7NJ1ytXtPc4=",
+   "pom": "sha256-6FLChOXOUDv+NHmC+SExSEGNEb5LsHOsjt7KjOAP8tc="
   },
-  "net/bytebuddy#byte-buddy-parent/1.17.7": {
-   "pom": "sha256-ilfiDczgDaccM+8+GdndhY/p0gQsouK8onhxcA1SaYw="
+  "net/bytebuddy#byte-buddy-parent/1.18.1": {
+   "pom": "sha256-8hImqSFdCYUqNOkJiXavzqp9qI2ojDjwl0Hwfc9wPio="
   },
   "net/bytebuddy#byte-buddy-parent/1.18.3": {
    "pom": "sha256-kOpTFzFQjup1/5KVFBxQjX+aU9GgX0W4D49JmVIUJu8="
@@ -937,6 +1170,33 @@
    "jar": "sha256-xKRFQmw8KGFmaGO4QsxOx7uxxCJv79NwttL+g9bE/w8=",
    "pom": "sha256-laENz7O6mq1NC16cUjqNWDN3vuXs1Lo34Z5Vo0Zn8Hk="
   },
+  "org/avaje#java11-oss/3.10": {
+   "pom": "sha256-Rzw5AnKsOc98UobjkG0cuONRvPZx/DmJ5u/EWAVM6y0="
+  },
+  "org/avaje#java11-oss/3.12": {
+   "pom": "sha256-bm0SQxBMr3j042yJ8XkmguWFuzO/1R+TIi6BQ/5m/Uo="
+  },
+  "org/avaje#java11-oss/3.7": {
+   "pom": "sha256-z1ksF5evunYVnPeNjJyfgRnEm2KPgzFuoDknWZ35HNw="
+  },
+  "org/avaje#java11-oss/3.9": {
+   "pom": "sha256-lXoxPa0xZw1TYjGBzMDZvGJroWck3LSnfttj9Rg4jPY="
+  },
+  "org/avaje#java11-oss/4.5": {
+   "pom": "sha256-uOJinf+JVfmNsz0vqrlijOn3N37Ce0depSe7bv8Cnbk="
+  },
+  "org/avaje#java11-oss/5.1": {
+   "pom": "sha256-xQmlKbXQ/J7cWKEbonSDsQxFE1A5E2iNNJYQwgNxhwc="
+  },
+  "org/avaje#java11-oss/5.2": {
+   "pom": "sha256-C+WZGCSgT2Xyq0yWv8Xme9q4SNXTZIU3B0xWklHRcis="
+  },
+  "org/avaje#java8-oss/3.4": {
+   "pom": "sha256-Oqvv9/H4LY7ipezn9BWGcfCqXTRdrAWgPmcVP3rDlIQ="
+  },
+  "org/avaje#java8-oss/5.0": {
+   "pom": "sha256-OCxbF2LEvtLB1l+STnvtKXNLgB9hD0Ycv/UDXrB+VnI="
+  },
   "org/codehaus/plexus#plexus-utils/3.6.0": {
    "jar": "sha256-J+8TDjLCNgkOQI+1SY2Uy56ibRQHD7HImF1ge2LQmNE=",
    "pom": "sha256-YTgwBIFHHH/mrrEV+RKWH4huGkbunCvShBtlGEgk2ig="
@@ -948,12 +1208,22 @@
    "jar": "sha256-MaeZrV1VIoGVhCiA9MDhxPvMhVwEcNlF0JMywQ+ufbQ=",
    "pom": "sha256-LTu74XI8etUnjOXJauVdl7LN+1jhTEI+xl+PMzkIyd0="
   },
+  "org/eclipse/angus#angus-activation-project/2.0.1": {
+   "pom": "sha256-wxdtWY0dwW67QG/aGoexTEUBqjNfBa584+Rq6p6NsbU="
+  },
+  "org/eclipse/angus#angus-activation/2.0.1": {
+   "jar": "sha256-siZ2GBWGjt+JZMHXHm0tVKsjjCeIUHBhtOBjOTO0wTE=",
+   "pom": "sha256-Z8XrD/f1JeoaGY8C2v7nfg0qUxudkIBxvEBhOGrgQO8="
+  },
   "org/eclipse/ee4j#project/1.0.6": {
    "pom": "sha256-Tn2DKdjafc8wd52CQkG+FF8nEIky9aWiTrkHZ3vI1y0="
   },
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
   },
+  "org/eclipse/ee4j#project/1.0.8": {
+   "pom": "sha256-DQx7blSjXq9sJG4QfrGox6yP8KC4TEibB6NXcTrfZ0s="
+  },
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
@@ -974,6 +1244,21 @@
    "jar": "sha256-hu5nxwQCeLrFIEtXH3OLi4WfAUzrX4lr2TW6y9rzPLk=",
    "pom": "sha256-1fHrAa2xZ1jnWg9ffbPub/bE4W2zEV9GU2SVuXDCNV4="
   },
+  "org/glassfish/jaxb#jaxb-bom/4.0.3": {
+   "pom": "sha256-Zg8EhAYlliYXiumpcrA86VFmXDPDM8q0U7EXi40NJBU="
+  },
+  "org/glassfish/jaxb#jaxb-core/4.0.3": {
+   "jar": "sha256-1tdcQidSaE+/BN10ohaY/q4OSkBsKJK1rwLSPcl7KsY=",
+   "pom": "sha256-crhKVGcO3sRAUgH3Heo7C/aYJbrkFjNtfzFAbGnHoyc="
+  },
+  "org/glassfish/jaxb#jaxb-runtime/4.0.3": {
+   "jar": "sha256-eV4tvdPmTIun5TLjX4MTZgOTGo6aO1/+sF+fSDratuA=",
+   "pom": "sha256-sloOI7PxuK4yG6wnNyC3TCIqN0DdHj3h6W1ItF8ukW0="
+  },
+  "org/glassfish/jaxb#txw2/4.0.3": {
+   "jar": "sha256-3welGAG5leRK7JqV74ddlfu43ih0QX3mBm2E9zHLnpw=",
+   "pom": "sha256-i4TetIZ5zAQrPL7GjXA9+c6May+SOdqKKOPKqp7a1Nk="
+  },
   "org/hamcrest#hamcrest-core/1.3": {
    "jar": "sha256-Zv3vkelzk0jfeglqo4SlaF9Oh1WEzOiThqekclHE2Ok=",
    "pom": "sha256-/eOGp5BRc6GxA95quCBydYS1DQ4yKC4nl3h8IKZP+pM="
@@ -1045,6 +1330,10 @@
    "module": "sha256-v/EC0wjRgUHrv+gdhjsFmaMPe7rK291WmKnUNpL9pi8=",
    "pom": "sha256-rhFA2ksa+nWxxD/+oO8MreDDR/r1mWO1xJk/RzJwCNQ="
   },
+  "org/junit#junit-bom/5.12.2": {
+   "module": "sha256-3nCsXZGlJlbYiQptI7ngTZm5mxoEAlMN7K1xvzGyc14=",
+   "pom": "sha256-zvgP7IZFT2gGv7DfJGabXG8y4styhTnqhZ9H39ybvBc="
+  },
   "org/junit#junit-bom/5.13.1": {
    "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
    "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
@@ -1069,6 +1358,10 @@
    "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
    "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
   },
+  "org/junit#junit-bom/5.8.2": {
+   "module": "sha256-QM+tmT+nDs3yr3TQxW2hSE7iIJZL6Pkyz+YyvponM/o=",
+   "pom": "sha256-g2Bpyp6O48VuSDdiItopEmPxN70/0W2E/dR+/MPyhuI="
+  },
   "org/junit#junit-bom/6.0.3": {
    "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
    "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
@@ -1078,6 +1371,10 @@
    "module": "sha256-6k1/evmsFrsuF34miQeJb6PG+a5QcmBNRoLXrv/inKg=",
    "pom": "sha256-dmyA+zGOFgDr9smpId6AGIexVIqigtataRiLdgjVbUc="
   },
+  "org/junit/jupiter#junit-jupiter-engine/5.8.2": {
+   "module": "sha256-pWIExxbCN5lwyo4/4qcuOgMM2QJzKNPOFFfdEMAVDn4=",
+   "pom": "sha256-Ckt92UuvnF+7ZaLpFz0IUii9ACQhNkgCWtBnAk8cZrs="
+  },
   "org/junit/jupiter#junit-jupiter-engine/6.0.3": {
    "jar": "sha256-Hi+rYa0n6gj8fHDdlnfPjG0a5UNNQtz91jOxLH58BNA=",
    "module": "sha256-03TlhvHApdyh+00ZNJ4KgEqRc7lh+EHijPxYgeLmUV0=",
@@ -1330,6 +1627,10 @@
    "jar": "sha256-hvMPqHdfo6Ys2znR7XimAZFkwQWIZASNQsvuJE4m6EA=",
    "pom": "sha256-Q5HcceKs5oshCpdj6SnnNlNIAD3bXh9g9G7ciAnCLw4="
   },
+  "org/xerial#sqlite-jdbc/3.53.1.0": {
+   "jar": "sha256-KKzuz8yVNWRb0Z+piDhXA8e4mYLBUGpoVfWUK0Ay7KY=",
+   "pom": "sha256-lwYjDFkjTyp0poFWvg4Ye7HJuJu5uSRvy+igLiFQgQM="
+  },
   "org/yaml#snakeyaml/2.4": {
    "jar": "sha256-73ea9dKand6MxwzgNB9cb3c14j7f+Whc6qnTU1m3u38=",
    "pom": "sha256-4VSjIxzWzeaKq/J0/RiWTUmpwaX16e079HHprnvfCOY="
diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
index 72b8ac4404d2..b3adb6dff4ba 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "ed-odyssey-materials-helper";
-  version = "3.6.6";
+  version = "3.8.2";
 
   src = fetchFromGitHub {
     owner = "jixxed";
     repo = "ed-odyssey-materials-helper";
     tag = version;
-    hash = "sha256-ljCN2tW7iH+kTiSXwUt+OsAhjYKlAy0W5x/JDmQeR6M=";
+    hash = "sha256-fO8SbSZ9igDG+G4p+eeBJx29GHvw4xDYezKiCZpsVsE=";
   };
 
   nativeBuildInputs = [
